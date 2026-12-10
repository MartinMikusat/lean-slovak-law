#!/usr/bin/env python3
"""
Memory-bounded Lean 4 builder for `SkLaw` with build-cost telemetry.

Lake 5.0 spawns up to N_CPU concurrent `lean` processes when building the root
`SkLaw` target, which can spike RAM on 32 GB machines (especially on Layer 4
`SkLaw.Cross.*` shards that import many act `.olean` files).

This wrapper builds in topological layers with an explicit concurrency cap
(`--jobs 2` by default for act and gap shards, `1` for heavy cross-statute
shards), keeping peak memory comfortable while preserving 100% of Lake's
incremental `.olean` caching and full kernel verification.

Writes machine-readable build telemetry to `results/build.json`.
"""

from __future__ import annotations

import argparse
import datetime
import json
import os
import platform
import resource
import subprocess
import sys
import time
from pathlib import Path


def run_lake(targets: list[str], env: dict[str, str]) -> None:
    cmd = ["lake", "build", *targets]
    res = subprocess.run(cmd, env=env)
    if res.returncode != 0:
        sys.exit(res.returncode)


def peak_child_rss_mb() -> float:
    rss = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
    if sys.platform == "darwin":
        return round(rss / (1024 * 1024), 1)
    return round(rss / 1024, 1)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--jobs", type=int, default=2, help="Max concurrent act/gap shards per batch (default: 2)")
    ap.add_argument("--cross-jobs", type=int, default=1, help="Max concurrent cross shards per batch (default: 1)")
    ap.add_argument("--no-telemetry", action="store_true", help="Do not write results/build.json")
    args = ap.parse_args()

    env = os.environ.copy()
    elan_bin = str(Path.home() / ".elan" / "bin")
    if elan_bin not in env.get("PATH", ""):
        env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"

    t0 = time.time()
    phases: dict[str, float] = {}

    p0 = time.time()
    core_targets = ["SkLaw.Basic", "SkLaw.Index", "SkLaw.Proofs"]
    if Path("SkLaw/GapCert.lean").exists():
        core_targets.append("SkLaw.GapCert")
    print(f"[build] Layer 1 & 2: {', '.join(core_targets)}", flush=True)
    run_lake(core_targets, env)
    phases["layer1_2_core_s"] = round(time.time() - p0, 2)

    p0 = time.time()
    act_mods = sorted(f"SkLaw.Acts.{p.stem}" for p in Path("SkLaw/Acts").glob("Shard*.lean"))
    batch = max(1, args.jobs)
    print(f"[build] Layer 3: {len(act_mods)} act shards (batch size {batch})", flush=True)
    for i in range(0, len(act_mods), batch):
        chunk = act_mods[i : i + batch]
        if i % (batch * 10) == 0:
            print(f"[build]   acts {i + 1}..{min(i + batch, len(act_mods))}/{len(act_mods)} ({time.time()-t0:.0f}s)", flush=True)
        run_lake(chunk, env)
    phases["layer3_acts_s"] = round(time.time() - p0, 2)

    p0 = time.time()
    cross_dir = Path("SkLaw/Cross")
    cross_mods = sorted(f"SkLaw.Cross.{p.stem}" for p in cross_dir.glob("Cross*.lean")) if cross_dir.exists() else []
    cbatch = max(1, args.cross_jobs)
    if cross_mods:
        print(f"[build] Layer 4: {len(cross_mods)} cross-statute shards (batch size {cbatch})", flush=True)
        for i in range(0, len(cross_mods), cbatch):
            chunk = cross_mods[i : i + cbatch]
            print(f"[build]   cross {i + 1}..{min(i + cbatch, len(cross_mods))}/{len(cross_mods)} ({time.time()-t0:.0f}s)", flush=True)
            run_lake(chunk, env)
    phases["layer4_cross_s"] = round(time.time() - p0, 2)

    p0 = time.time()
    gap_dir = Path("SkLaw/VerifyGaps")
    gap_mods = sorted(f"SkLaw.VerifyGaps.{p.stem}" for p in gap_dir.glob("*.lean")) if gap_dir.exists() else []
    if gap_mods:
        print(f"[build] Layer 4b (100% Gap Certs): {len(gap_mods)} gap shards (batch size {batch})", flush=True)
        for i in range(0, len(gap_mods), batch):
            chunk = gap_mods[i : i + batch]
            if i % (batch * 5) == 0:
                print(f"[build]   gaps {i + 1}..{min(i + batch, len(gap_mods))}/{len(gap_mods)} ({time.time()-t0:.0f}s)", flush=True)
            run_lake(chunk, env)
    phases["layer4b_gaps_s"] = round(time.time() - p0, 2)

    p0 = time.time()
    rules_dir = Path("SkLaw/Rules")
    rules_mods = sorted(f"SkLaw.Rules.{p.stem}" for p in rules_dir.glob("*.lean")) if rules_dir.exists() else []
    if rules_mods:
        print(f"[build] Layer 6 (L3 Rules): {', '.join(rules_mods)}", flush=True)
        run_lake(rules_mods, env)
    phases["layer6_rules_s"] = round(time.time() - p0, 2)

    p0 = time.time()
    for extra in (
        "SkLaw.PlainCross",
        "SkLaw.VerifyFaults",
        "SkLaw.VerifyPlainCross",
        "SkLaw.VerifyPlainCrossLarge1",
        "SkLaw.VerifyPlainCrossLarge2",
        "SkLaw.VerifyCrossTop",
        "SkLaw.VerifyPlainInternalTop",
        "SkLaw.VerifyExternalFaults",
        "SkLaw.AuditAxioms",
    ):
        extra_path = Path(extra.replace(".", "/") + ".lean")
        if extra_path.exists():
            print(f"[build] Layer 5 / Verification: {extra} ({time.time()-t0:.0f}s)", flush=True)
            run_lake([extra], env)
    phases["layer5_verify_s"] = round(time.time() - p0, 2)

    p0 = time.time()
    print("[build] Root module: SkLaw", flush=True)
    run_lake(["SkLaw"], env)
    phases["root_s"] = round(time.time() - p0, 2)

    total_s = round(time.time() - t0, 2)
    rss_mb = peak_child_rss_mb()
    print(f"[build] Complete in {total_s:.1f}s (peak child RSS {rss_mb:.1f} MB).", flush=True)

    if not args.no_telemetry:
        toolchain = Path("lean-toolchain").read_text(encoding="utf-8").strip() if Path("lean-toolchain").exists() else "unknown"
        telemetry = {
            "recorded_at_utc": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
            "lean_toolchain": toolchain,
            "platform": platform.platform(),
            "jobs": args.jobs,
            "cross_jobs": args.cross_jobs,
            "act_shards": len(act_mods),
            "cross_shards": len(cross_mods),
            "gap_shards": len(gap_mods),
            "rule_modules": len(rules_mods),
            "total_wall_seconds": total_s,
            "peak_child_rss_mb": rss_mb,
            "phases_seconds": phases,
        }
        Path("results").mkdir(parents=True, exist_ok=True)
        Path("results/build.json").write_text(json.dumps(telemetry, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
