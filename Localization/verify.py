"""Verify the optional C19 localization extension against Hua's pinned source."""

import argparse
import hashlib
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent.parent
BLOB = "42ce74a3cf73661027c475b841cec822260d1f00"
MODULE = "KleinGordonFormal.Core.KleinGordon002ScalarTangent"


def run(*command, env=None, capture_output=False):
    return subprocess.run(command, cwd=ROOT, check=True, env=env,
                          capture_output=capture_output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("leanpool_checkout", type=Path, nargs="?",
                        help="Local LeanPool checkout containing the pinned proof blob")
    parser.add_argument("--upstream-file", type=Path, help="Exact pinned Hua Lean source file")
    parser.add_argument("--in-lake", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    if (args.leanpool_checkout is None) == (args.upstream_file is None):
        parser.error("Supply either a local LeanPool checkout or --upstream-file")
    upstream_args = (
        ["--upstream-file", str(args.upstream_file.resolve())]
        if args.upstream_file else [str(args.leanpool_checkout.resolve())]
    )
    if not args.in_lake:
        run("lake", "build", MODULE)
        run("lake", "env", sys.executable, str(Path(__file__).resolve()),
            *upstream_args, "--in-lake")
        return

    build = ROOT / ".lake" / "c19-localization"
    source = build / "LeanPool" / "DiscreteCombesThomas.lean"
    source.parent.mkdir(parents=True, exist_ok=True)
    data = (args.upstream_file.read_bytes() if args.upstream_file else
            run("git", "-C", str(args.leanpool_checkout.resolve()),
                "cat-file", "blob", BLOB, capture_output=True).stdout)
    actual = hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()
    if actual != BLOB:
        raise SystemExit(f"Unexpected upstream proof blob: {actual}")
    source.write_bytes(data)
    env = os.environ.copy()
    env["LEAN_PATH"] = os.pathsep.join(filter(None, [str(build), env.get("LEAN_PATH")]))
    run("lean", f"--root={build}", "-o", str(source.with_suffix(".olean")),
        str(source), env=env)

    own = ROOT / "Localization" / "C19CombesThomas.lean"
    target = build / "Localization" / "C19CombesThomas.olean"
    target.parent.mkdir(parents=True, exist_ok=True)
    run("lean", "-DmaxSynthPendingDepth=3", "-DwarningAsError=true", "-o", str(target),
        str(own.relative_to(ROOT)), env=env)

    core = ROOT / "Localization" / "C19RotatingCoreCertificate.lean"
    core_target = build / "Localization" / "C19RotatingCoreCertificate.olean"
    run("lean", "-DmaxSynthPendingDepth=3", "-DwarningAsError=true", "-o", str(core_target),
        str(core.relative_to(ROOT)), env=env)

    for name in ("C19RotatingSector", "C19NonlinearTail", "C19IntegratedTail"):
        own = ROOT / "Localization" / f"{name}.lean"
        target = build / "Localization" / f"{name}.olean"
        run("lean", "-DmaxSynthPendingDepth=3", "-DwarningAsError=true", "-o", str(target),
            str(own.relative_to(ROOT)), env=env)

    declarations = (
        "native_exterior_decay_in_cells",
        "native_detuning_pos_iff",
        "RotatingCore.trial_energy_lt",
        "RotatingCore.well_at_nine_exceeds_budget",
        "RotatingCore.multiplier_lt",
        "RotatingCore.tail_margin",
        "RotatingCore.core_lower_bound_pos",
        "RotatingCore.eliminate_area",
        "RotatingCore.chi_lt_vacuum_at_max",
        "Rotating.phase_acceleration",
        "Rotating.phase_update_equations",
        "Rotating.harmonic_native_update",
        "Rotating.nonlinear_exterior_decay_in_cells",
        "Rotating.native_rotating_nonlinear_tail",
        "Rotating.native_rotating_integrated_tail",
    )
    smoke = build / "Audit.lean"
    smoke.write_text(
        "import Localization.C19CombesThomas\n"
        "import Localization.C19RotatingCoreCertificate\n"
        "import Localization.C19NonlinearTail\n"
        "import Localization.C19IntegratedTail\n"
        + "".join(f"#print axioms KleinGordonFormal.Localization.{name}\n"
                  for name in declarations),
        encoding="utf-8",
    )
    raw = run("lean", str(smoke.relative_to(ROOT)), env=env, capture_output=True).stdout
    report = raw.decode("utf-8", errors="replace")
    print(report, end="")
    audited = {"propext", "Classical.choice", "Quot.sound"}
    for block in report.split("depends on axioms: [")[1:]:
        axioms = block.split("]", 1)[0]
        if set(a.strip() for a in axioms.split(",")) - audited:
            raise SystemExit(f"Unexpected axiom: {axioms}")
    if not all(f"\'KleinGordonFormal.Localization.{name}\'" in report for name in declarations):
        raise SystemExit("Missing theorem from the axiom audit")


if __name__ == "__main__":
    main()
