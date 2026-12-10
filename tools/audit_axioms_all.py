#!/usr/bin/env python3
"""
Memory-bounded full-corpus Lean 4 kernel axiom auditor.

Runs `Lean.collectAxioms` in small sequential module batches via `lake env lean --stdin`
so peak RAM stays low while auditing 100% of all `theorem` declarations in the `SkLaw`
namespace across every shard and certification module.

Fails non-zero if any theorem depends on `sorryAx`, `Lean.ofReduceBool` (`native_decide`),
`Lean.trustCompiler`, or any non-standard axiom.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
import time
from pathlib import Path

COUNT_RE = re.compile(r"BATCH_AUDITED:(\d+)")


def make_lean_snippet(modules: list[str]) -> str:
    imports = "\n".join(f"import {m}" for m in modules)
    return f"""import Lean
{imports}

open Lean Elab Command in
#eval show CommandElabM Unit from do
  let allowed : List Name := [`propext, `Classical.choice, `Quot.sound]
  let env ← getEnv
  let mut checked := 0
  let mut seen : NameSet := {{}}
  for (nm, info) in env.constants.fold (init := #[]) (fun acc n i =>
      if n.getRoot == `SkLaw then acc.push (n, i) else acc) do
    match info with
    | .thmInfo _ =>
        if !seen.contains nm then
          seen := seen.insert nm
          let axioms ← collectAxioms nm
          for ax in axioms do
            if !allowed.contains ax then
              throwError "Disallowed axiom `{{ax}}` used in `{{nm}}`"
          checked := checked + 1
    | _ => pure ()
  IO.println s!"BATCH_AUDITED:{{checked}}"
"""


def run_batch(label: str, modules: list[str], env: dict[str, str]) -> int:
    t0 = time.time()
    code = make_lean_snippet(modules)
    res = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input=code,
        text=True,
        capture_output=True,
        env=env,
        timeout=300,
    )
    if res.returncode != 0:
        print(f"[FAIL] {label}:", file=sys.stderr)
        print(res.stdout, file=sys.stderr)
        print(res.stderr, file=sys.stderr)
        sys.exit(res.returncode)
    m = COUNT_RE.search(res.stdout)
    if not m:
        print(f"[FAIL] {label}: missing BATCH_AUDITED marker", file=sys.stderr)
        print(res.stdout, file=sys.stderr)
        sys.exit(1)
    n = int(m.group(1))
    print(f"[PASS] {label}: {n} theorems kernel-audited ({time.time() - t0:.1f}s)", flush=True)
    return n


def main() -> None:
    env = os.environ.copy()
    elan_bin = str(Path.home() / ".elan" / "bin")
    if elan_bin not in env.get("PATH", ""):
        env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"

    act_mods = sorted(f"SkLaw.Acts.{p.stem}" for p in Path("SkLaw/Acts").glob("Shard*.lean"))
    cross_mods = sorted(f"SkLaw.Cross.{p.stem}" for p in Path("SkLaw/Cross").glob("Cross*.lean"))
    cert_mods = [
        "SkLaw.Basic",
        "SkLaw.Index",
        "SkLaw.Proofs",
        "SkLaw.PlainCross",
        "SkLaw.VerifyFaults",
        "SkLaw.VerifyPlainCross",
        "SkLaw.VerifyPlainCrossLarge1",
        "SkLaw.VerifyPlainCrossLarge2",
        "SkLaw.VerifyCrossTop",
        "SkLaw.VerifyPlainInternalTop",
        "SkLaw.VerifyExternalFaults",
    ]

    batches: list[tuple[str, list[str]]] = []
    # 4 sequential batches of ~40 act shards
    for i in range(0, len(act_mods), 41):
        chunk = act_mods[i : i + 41]
        batches.append((f"Acts {chunk[0].split('.')[-1]}..{chunk[-1].split('.')[-1]}", chunk))
    # 3 sequential batches of ~48 cross shards
    for i in range(0, len(cross_mods), 48):
        chunk = cross_mods[i : i + 48]
        batches.append((f"Cross {chunk[0].split('.')[-1]}..{chunk[-1].split('.')[-1]}", chunk))
    # Certification + Layer 5 modules
    batches.append(("Core + Layer 5 + Verify*", cert_mods))

    t_all = time.time()
    print(f"Running full-corpus Lean.collectAxioms sweep across {len(batches)} sequential batches...", flush=True)
    for label, mods in batches:
        run_batch(label, mods, env)
    print(f"PASS: 100% of all {len(act_mods) + len(cross_mods) + len(cert_mods)} SkLaw modules kernel-audited in {time.time() - t_all:.1f}s — zero sorryAx/native_decide/custom axioms.", flush=True)


if __name__ == "__main__":
    main()
