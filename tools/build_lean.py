#!/usr/bin/env python3
"""
Memory-bounded Lean 4 builder for `SkLaw`.

Lake 5.0 spawns up to N_CPU concurrent `lean` processes when building the root
`SkLaw` target, which can spike RAM on 32 GB machines (especially on Layer 4
`SkLaw.Cross.*` shards that import many act `.olean` files).

This wrapper builds in topological layers with an explicit concurrency cap
(`--jobs 2` by default for act shards, `1` for heavy cross-statute shards),
keeping peak memory comfortable while preserving 100% of Lake's incremental
`.olean` caching and full kernel verification.
"""

from __future__ import annotations

import argparse
import os
import subprocess
import sys
import time
from pathlib import Path


def run_lake(targets: list[str], env: dict[str, str]) -> None:
    cmd = ["lake", "build", *targets]
    res = subprocess.run(cmd, env=env)
    if res.returncode != 0:
        sys.exit(res.returncode)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--jobs", type=int, default=2, help="Max concurrent act shards per batch (default: 2)")
    ap.add_argument("--cross-jobs", type=int, default=1, help="Max concurrent cross shards per batch (default: 1)")
    args = ap.parse_args()

    env = os.environ.copy()
    elan_bin = str(Path.home() / ".elan" / "bin")
    if elan_bin not in env.get("PATH", ""):
        env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"

    t0 = time.time()
    print("[build] Layer 1 & 2: SkLaw.Basic, SkLaw.Index, SkLaw.Proofs", flush=True)
    run_lake(["SkLaw.Basic", "SkLaw.Index", "SkLaw.Proofs"], env)

    act_mods = sorted(f"SkLaw.Acts.{p.stem}" for p in Path("SkLaw/Acts").glob("Shard*.lean"))
    batch = max(1, args.jobs)
    print(f"[build] Layer 3: {len(act_mods)} act shards (batch size {batch})", flush=True)
    for i in range(0, len(act_mods), batch):
        chunk = act_mods[i : i + batch]
        if i % (batch * 10) == 0:
            print(f"[build]   acts {i + 1}..{min(i + batch, len(act_mods))}/{len(act_mods)} ({time.time()-t0:.0f}s)", flush=True)
        run_lake(chunk, env)

    cross_dir = Path("SkLaw/Cross")
    cross_mods = sorted(f"SkLaw.Cross.{p.stem}" for p in cross_dir.glob("Cross*.lean")) if cross_dir.exists() else []
    cbatch = max(1, args.cross_jobs)
    if cross_mods:
        print(f"[build] Layer 4: {len(cross_mods)} cross-statute shards (batch size {cbatch})", flush=True)
        for i in range(0, len(cross_mods), cbatch):
            chunk = cross_mods[i : i + cbatch]
            print(f"[build]   cross {i + 1}..{min(i + cbatch, len(cross_mods))}/{len(cross_mods)} ({time.time()-t0:.0f}s)", flush=True)
            run_lake(chunk, env)

    for extra in ("SkLaw.PlainCross", "SkLaw.VerifyFaults", "SkLaw.VerifyPlainCross", "SkLaw.VerifyPlainCrossLarge1", "SkLaw.VerifyPlainCrossLarge2", "SkLaw.VerifyCrossTop", "SkLaw.VerifyPlainInternalTop", "SkLaw.VerifyExternalFaults", "SkLaw.AuditAxioms"):
        extra_path = Path(extra.replace(".", "/") + ".lean")
        if extra_path.exists():
            print(f"[build] Layer 5 / Verification: {extra} ({time.time()-t0:.0f}s)", flush=True)
            run_lake([extra], env)

    print("[build] Root module: SkLaw", flush=True)
    run_lake(["SkLaw"], env)
    print(f"[build] Complete in {time.time() - t0:.1f}s.", flush=True)


if __name__ == "__main__":
    main()
