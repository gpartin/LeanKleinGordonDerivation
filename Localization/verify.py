"""Verify the optional C19 localization extension against Hua's pinned source."""

import argparse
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
    parser.add_argument("leanpool_checkout", type=Path,
                        help="Local LeanPool checkout containing the pinned proof blob")
    parser.add_argument("--in-lake", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    upstream = args.leanpool_checkout.resolve()
    if not args.in_lake:
        run("lake", "build", MODULE)
        run("lake", "env", sys.executable, str(Path(__file__).resolve()), str(upstream), "--in-lake")
        return

    build = ROOT / ".lake" / "c19-localization"
    source = build / "LeanPool" / "DiscreteCombesThomas.lean"
    source.parent.mkdir(parents=True, exist_ok=True)
    source.write_bytes(run("git", "-C", str(upstream), "cat-file", "blob", BLOB,
                           capture_output=True).stdout)
    env = os.environ.copy()
    env["LEAN_PATH"] = os.pathsep.join(filter(None, [str(build), env.get("LEAN_PATH")]))
    run("lean", f"--root={build}", "-o", str(source.with_suffix(".olean")),
        str(source), env=env)

    own = ROOT / "Localization" / "C19CombesThomas.lean"
    target = build / "Localization" / "C19CombesThomas.olean"
    target.parent.mkdir(parents=True, exist_ok=True)
    run("lean", "-DwarningAsError=true", "-o", str(target),
        str(own.relative_to(ROOT)), env=env)

    smoke = build / "Audit.lean"
    smoke.write_text(
        "import Localization.C19CombesThomas\n"
        "#print axioms KleinGordonFormal.Localization.native_exterior_decay_in_cells\n"
        "#print axioms KleinGordonFormal.Localization.native_detuning_pos_iff\n",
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
    if report.count("native_") != 2:
        raise SystemExit("Missing theorem from the axiom audit")


if __name__ == "__main__":
    main()
