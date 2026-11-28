#!/usr/bin/env python3
"""Reproduce the mass-splitting experiment against the November massive-QCD release."""
import argparse
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import textwrap


MODULES = (
    "Interface", "Bands", "Head", "Ranges", "Scales", "Tuning", "Run",
    "Full", "Main", "Running", "Thresholds", "MassScale",
)
SOURCE_HASHES = {
    "YM/VStages/FullRun.lean": "c4e8dcec347d5a31e1762fa94368a953f27961ebae921b60999cd2c2761ddcd0",
    "YM/Mistral/Orchid.lean": "1ccdd5999c905926a9a16c71feaf077c7f62f8b8c19abc1784d276de55c8c703",
    "YM/Mistral/Aster.lean": "9f49db991cb41df8528cf7ebd4c8fdcf002e3d980e231fac6e938ae22048a2ab",
}
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
REQUIRED_AUDITS = {
    "Tenfold.theoryAt_iff_exists_signals", "Tenfold.measured_tenfold",
    "Tenfold.unbounded_amplification", "Tenfold.nominal_tenfold",
    "Tenfold.common_mass_family", "Tenfold.calibrated_mean_proxy_interval",
    "Tenfold.small_in_reference_heavy_to_proxy", "Tenfold.path_running_any_lambda",
    "Tenfold.every_light_count_in_leading_test",
    "Tenfold.Thresholds.allowed_interval", "Tenfold.Thresholds.every_count",
    "Tenfold.Thresholds.common_scale_covariance", "Tenfold.Thresholds.guarded_window",
}


def upstream_sources(proof):
    sources = {}
    for name, expected in SOURCE_HASHES.items():
        data = (proof / name).read_bytes()
        if hashlib.sha256(data).hexdigest() != expected:
            raise ValueError(f"Upstream source differs from the pinned proof: {name}")
        sources[name] = data.decode().splitlines(keepends=True)
    return sources


def render(template, sources):
    output = []
    for line in template.splitlines(keepends=True):
        if not line.startswith("-- upstream "):
            output.append(line)
            continue
        _, _, name, start, end, indent = line.split()
        source = sources[name]
        first, last = int(start), int(end)
        if not 1 <= first <= last <= len(source):
            raise ValueError(f"Invalid source range {first}–{last} in {name}")
        output.append(textwrap.indent("".join(source[first - 1:last]), " " * int(indent)))
    return "".join(output)


def replay(proof, output, supplied_path, kernel_replay):
    source_dir = output / "src" / "Tenfold"
    library = output / "lib"
    source_dir.mkdir(parents=True, exist_ok=True)
    (library / "Tenfold").mkdir(parents=True, exist_ok=True)
    definitions = Path(__file__).resolve().parent / "Tenfold"
    originals = upstream_sources(proof)
    imports = set()
    for name in MODULES:
        file = definitions / f"{name}.lean"
        source = file.read_text() if file.exists() else render(file.with_suffix(".lean.in").read_text(), originals)
        (source_dir / f"{name}.lean").write_text(source)
        imports.update(
            imp for imp in re.findall(r"^import ([\w.]+)$", source, re.MULTILINE)
            if not imp.startswith("Tenfold.")
        )

    def lake_environment(variable):
        return subprocess.check_output(["lake", "env", "printenv", variable], cwd=proof, text=True).strip()

    requested_path = supplied_path or lake_environment("LEAN_PATH")
    relative_to = Path.cwd() if supplied_path else proof
    roots = [(relative_to / p).resolve() for p in requested_path.split(os.pathsep) if p]
    upstream_path = os.pathsep.join(map(str, roots))
    missing = []
    for name in sorted(imports):
        relative = Path(*name.split(".")).with_suffix(".olean")
        if not any((root / relative).is_file() for root in roots):
            missing.append(name)
    if missing:
        if supplied_path:
            raise ValueError("Missing compiled imports on the supplied path: " + ", ".join(missing))
        subprocess.run(["lake", "build", *[f"+{name}:olean" for name in missing]], cwd=proof, check=True)

    lean = subprocess.check_output(["lake", "env", "which", "lean"], cwd=proof, text=True).strip()
    print(subprocess.check_output([lean, "--version"], text=True).strip(), flush=True)
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(library), upstream_path]))
    audited = set()
    for name in MODULES:
        print(f"Checking Tenfold.{name}", flush=True)
        result = subprocess.run([
            lean, "-j1", "-DautoImplicit=false", "-DmaxRecDepth=4096", "-DmaxHeartbeats=0",
            "-DwarningAsError=true", "-o", str(library / "Tenfold" / f"{name}.olean"),
            str(source_dir / f"{name}.lean"),
        ], cwd=source_dir.parent, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        print(result.stdout, end="", flush=True)
        result.check_returncode()
        for theorem, names in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", result.stdout):
            axioms = {x.strip() for x in names.split(",") if x.strip()}
            if axioms - ALLOWED_AXIOMS:
                raise ValueError(f"Unexpected axioms for {theorem}: {sorted(axioms - ALLOWED_AXIOMS)}")
            audited.add(theorem)
    if REQUIRED_AUDITS - audited:
        raise ValueError("Missing axiom reports: " + ", ".join(sorted(REQUIRED_AUDITS - audited)))
    print(f"PASS — {len(MODULES)} modules, {len(audited)} theorem axiom reports.", flush=True)
    if kernel_replay:
        toolchain = Path(lean).resolve().parent.parent
        check_env = dict(env, LEAN_SYSROOT=str(toolchain), LEAN_NUM_THREADS="1")
        check_env["PATH"] = str(toolchain / "bin") + os.pathsep + env["PATH"]
        for name in MODULES:
            subprocess.run([str(toolchain / "bin/leanchecker"), "-v", f"Tenfold.{name}"],
                           cwd=proof, env=check_env, check=True)
        print("PASS — kernel replay from imports for every extension module.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("qcd", type=Path, help="root of the OpenAI-QCD-20261104 source checkout")
    parser.add_argument("--output", type=Path, help="keep expanded Lean sources and compiled objects here")
    parser.add_argument("--olean-path", help="use this exact prebuilt Lean search path in place of the Lake default")
    parser.add_argument("--kernel-replay", action="store_true", help="replay each new module's declarations from its imports")
    args = parser.parse_args()
    proof = args.qcd.resolve() / "proof"
    if args.output is not None:
        replay(proof, args.output.resolve(), args.olean_path, args.kernel_replay)
    else:
        with tempfile.TemporaryDirectory(prefix="qcd-mass-") as tmp:
            replay(proof, Path(tmp), args.olean_path, args.kernel_replay)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
