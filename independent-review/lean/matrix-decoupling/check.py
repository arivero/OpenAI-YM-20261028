#!/usr/bin/env python3
"""Check the finite and continuum fixtures against one pinned Lean release.

Each invocation builds its own extension modules in a fresh directory. Supply the
selected release's prebuilt library and its Mathlib dependencies via --olean-path,
or inspect that release's existing Lake build directories. No source checkout is modified.
"""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}
PINS = {
    'pure': '3456e5e75cf8d4cd558955a5c7638fba2d68f464',
    'chiral': '986dd35e0c0c930b90b0cd5886fb066ff7126be0',
    'chiral-extensions': '986dd35e0c0c930b90b0cd5886fb066ff7126be0',
    'qcd': '53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7',
}
ROOTS = {
    'pure': ['HeavyQuark.Common', 'HeavyQuark.Flavor', 'HeavyQuark.Frames'],
    'chiral': ['ChiralMass.Algebra', 'ChiralMass.Deformations', 'ChiralMass.Examples',
               'ChiralMass.Flavor', 'ChiralMass.Higgs', 'ChiralMass.Mirrors',
               'ChiralMass.Regulator', 'ChiralMass.Stiffness', 'ChiralMass.Branching',
               'ChiralMass.UVBounds', 'ChiralMass.EpsilonTrace', 'ChiralMass.TwoFamily',
               'ChiralMass.YukawaTrace'],
    'chiral-extensions': ['ChiralMass.GenerationLift', 'ChiralMass.GenerationPhase',
        'ChiralMass.GenerationBlocks', 'ChiralMass.GenerationTransport',
        'ChiralMass.GenerationGlobal', 'ChiralMass.GenerationReference',
        'ChiralMass.GenerationBaseline',
        'ChiralMass.DynamicalSymmetry', 'ChiralMass.YukawaPolynomial',
        'ChiralMass.RealizedCuts', 'ChiralMass.Pressure', 'ChiralMass.PressureBounds',
        'ChiralMass.PressureSelection', 'ChiralMass.FamilyDynamics',
        'ChiralMass.FamilyReadout', 'ChiralMass.FamilyGaugeIntegral',
        'ChiralMass.FamilyPressure', 'ChiralMass.YukawaBudget',
        'ChiralMass.RGTilt', 'ChiralMass.RGSusceptibility',
        'ChiralMass.ScalarYukawaJet', 'ChiralMass.YukawaWindow',
        'ChiralMass.FermionTransfer', 'ChiralMass.HighFermion',
        'ChiralMass.JointShell', 'ChiralMass.HighFermionFree',
        'ChiralMass.CutoffShellSum', 'ChiralMass.CutoffCounterexample',
        'ChiralMass.RGScalar', 'ChiralMass.RGScreening',
        'ChiralMass.MirrorPositive', 'ChiralMass.MirrorMulti', 'ChiralMass.PhysicalGrowth'],
    'qcd': ['MatrixModel.Continuum', 'MatrixModel.SoftExtension',
            'MatrixModel.Spectators', 'MatrixModel.Texture', 'MatrixModel.Extension',
            'MatrixModel.FreeSinglet', 'MatrixModel.Gram'],
}
REQUIRED = {
    'pure': {'HeavyQuark.every_su_joint'},
    'chiral': {'ChiralMass.Mirrors.massless_cont', 'ChiralMass.Mirrors.unbroken_mirror_limit',
               'ChiralMass.Branching.up_all_components',
               'ChiralMass.Branching.down_all_components',
               'ChiralMass.UVBounds.three_generation_rays', 'ChiralMass.EpsilonTrace.eps_trace',
               'ChiralMass.UVBounds.two_family_mixing', 'ChiralMass.UVBounds.one_family_coefficients',
               'ChiralMass.YukawaTrace.mixed_down', 'ChiralMass.YukawaTrace.mixed_up'},
    'chiral-extensions': {'ChiralMass.CutoffCounterexample.harmonic_price',
        'ChiralMass.CutoffCounterexample.increments_vanish',
        'ChiralMass.CutoffCounterexample.observing_nonconvergence',
        'ChiralMass.CutoffShellSum.schur_tail',
        'ChiralMass.CutoffShellSum.observing_scale_limit',
        'ChiralMass.CutoffShellSum.unbounded_higgs_ray',
        'ChiralMass.CutoffShellSum.physical_limit',
        'ChiralMass.HighFermionFree.openArmAntiperiodicLimit',
        'ChiralMass.HighFermionFree.flatCompressionInverse',
        'ChiralMass.HighFermionFree.flatTransitionBound',
        'ChiralMass.JointShell.closed_sq',
        'ChiralMass.JointShell.det_schur', 'ChiralMass.JointShell.upper_schur',
        'ChiralMass.JointShell.cubic_identity', 'ChiralMass.JointShell.cubic_error',
        'ChiralMass.FermionTransfer.normal_source_transfer',
        'ChiralMass.FermionTransfer.physical_upper_support',
        'ChiralMass.FermionTransfer.physical_lower_support',
        'ChiralMass.HighFermion.signedContractionPrice',
        'ChiralMass.HighFermion.signedContractionValue',
        'ChiralMass.HighFermion.dressedContractionBound',
        'ChiralMass.ScalarYukawaJet.full_source_probe',
        'ChiralMass.ScalarYukawaJet.smeared_tilt',
        'ChiralMass.YukawaWindow.ratio_at_or_above_two',
        'ChiralMass.YukawaWindow.ratio_below_two',
        'ChiralMass.YukawaWindow.quartic_intersection',
        'ChiralMass.YukawaBudget.requires_coordinate',
        'ChiralMass.YukawaProjection.subtract_from_interaction',
        'ChiralMass.RGTilt.tilted_mean_derivative',
        'ChiralMass.RGSusceptibility.lower_response',
        'ChiralMass.FamilyDynamics.all_families',
        'ChiralMass.FamilyDynamics.all_family_gauge',
        'ChiralMass.FamilyDynamics.all_family_pressure',
        'ChiralMass.FamilyYukawa.field_readouts',
        'ChiralMass.FamilyYukawa.extract_physical',
        'ChiralMass.FamilyYukawa.fluctuating_field_bound',
        'ChiralMass.GenerationRegulator.select_actual_parameters',
        'ChiralMass.GenerationBaseline.baseline_nonzero',
        'ChiralMass.Pressure.physical_relative_pressure',
        'ChiralMass.GenerationGlobal.orbit_all',
        'ChiralMass.GenerationTransport.log_fillN',
        'ChiralMass.DynamicalYukawa.realized_matrices',
        'ChiralMass.Pressure.ae_common', 'ChiralMass.Pressure.root_bound',
        'ChiralMass.Pressure.evaluation_lower', 'ChiralMass.RGScalar.shell_coercive',
        'ChiralMass.RGScreening.finite_ward_subtraction',
        'ChiralMass.MirrorResolvent.frame_det_positive',
        'ChiralMass.MirrorResolvent.multi_rotated_inverse_bound',
        'ChiralMass.PhysicalYukawa.source_background_growth',
        'ChiralMass.PhysicalYukawa.normalSource_cov',
        'ChiralMass.DynamicalYukawa.degree_bound'},
    'qcd': {'MatrixModel.two_frame_continuum', 'MatrixModel.noncommuting_generation_masses',
            'MatrixModel.Extension.continuum_with_matrix_regulators',
            'MatrixModel.FreeSinglet.wilson_lower', 'MatrixModel.gram_noncommuting'},
}
IMPORT = re.compile(r'^import\s+([\w.]+)\s*$', re.MULTILINE)
REPORT = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")


def checked(cmd, **kwargs):
    return subprocess.check_output(cmd, text=True, **kwargs).strip()


def run(args):
    repo = args.project.resolve()
    actual = checked(['git', '-C', str(repo), 'rev-parse', 'HEAD'])
    if actual != PINS[args.suite]:
        raise ValueError(f'{args.suite} checkout is {actual}, expected {PINS[args.suite]}')
    work = repo / 'proof' if args.suite == 'qcd' else repo
    if args.olean_path:
        upstream = [Path(p).resolve() for p in args.olean_path.split(os.pathsep) if p]
    else:
        # Inspect existing Lake output only: do not initialize or build dependencies.
        upstream = [work / '.lake/build/lib/lean']
        upstream.extend(sorted((work / '.lake/packages').glob('*/.lake/build/lib/lean')))
        upstream = [p.resolve() for p in upstream if p.is_dir()]
    # Resolve the installed toolchain without invoking Lake: even `lake env`
    # can initialize a missing dependency checkout.
    lean = checked(['elan', 'which', 'lean'], cwd=work)
    version = checked([lean, '--version'])
    if 'version 4.32.0' not in version:
        raise ValueError(f'Expected Lean 4.32.0, got {version}')
    local = HERE / 'src'
    roots = args.only_module if args.only_module else list(ROOTS[args.suite])
    visited, visiting, order, missing = set(), set(), [], set()

    def local_source(module):
        if module == 'HeavyQuark.SpecialUnitary':
            return HERE.parent / 'VariationSUN.lean'
        return local.joinpath(*module.split('.')).with_suffix('.lean')

    def walk(module):
        if module in visited:
            return
        if module in visiting:
            raise ValueError(f'Circular local imports at {module}')
        source = local_source(module)
        if not source.is_file():
            if module.startswith(('HeavyQuark.', 'ChiralMass.', 'MatrixModel.')):
                raise ValueError(f'Missing extension source {module}: {source}')
            rel = Path(*module.split('.')).with_suffix('.olean')
            if not any((p / rel).is_file() for p in upstream):
                missing.add(module)
            return
        visiting.add(module)
        for dep in IMPORT.findall(source.read_text()):
            walk(dep)
        visiting.remove(module)
        visited.add(module)
        order.append(module)

    for module in args.only_module or []:
        if not local_source(module).is_file():
            raise ValueError(f'Unknown local module: {module}')
    for module in roots:
        walk(module)
    if missing:
        raise ValueError('Missing compiled imports on selected profile: ' + ', '.join(sorted(missing)))
    print(version, flush=True)
    print(f'Profile {args.suite}: pinned {actual}', flush=True)
    with tempfile.TemporaryDirectory(prefix=f'matrix-decoupling-{args.suite}-') as tmp:
        out = Path(tmp)
        src, lib = out / 'src', out / 'lib'
        env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [lib, *upstream])))
        audited = set()
        for module in order:
            rel = Path(*module.split('.'))
            target = (src / rel).with_suffix('.lean')
            obj = (lib / rel).with_suffix('.olean')
            target.parent.mkdir(parents=True, exist_ok=True)
            obj.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(local_source(module), target)
            print(f'Checking {module}', flush=True)
            result = subprocess.run([lean, '-j1', '-DautoImplicit=false', '-DmaxRecDepth=4096',
                '-DmaxHeartbeats=0', '-DwarningAsError=true', '-o', str(obj), str(target)],
                cwd=src, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
            print(result.stdout, end='', flush=True)
            result.check_returncode()
            for theorem, names in REPORT.findall(result.stdout):
                axioms = {n.strip() for n in names.split(',') if n.strip()}
                if axioms - ALLOWED:
                    raise ValueError(f'Unexpected axioms for {theorem}: {sorted(axioms - ALLOWED)}')
                audited.add(theorem)
        if not args.only_module and REQUIRED[args.suite] - audited:
            raise ValueError('Missing axiom reports: ' + ', '.join(sorted(REQUIRED[args.suite] - audited)))
        print(f'PASS — {args.suite}: {len(order)} modules, {len(audited)} axiom reports.', flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('suite', choices=sorted(PINS))
    parser.add_argument('project', type=Path, help='root of the pinned release source checkout')
    parser.add_argument('--olean-path', help='exact release and Mathlib search path, separated by os.pathsep')
    parser.add_argument('--only-module', action='append', help='check this local module and its local dependencies; may be repeated')
    run(parser.parse_args())


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
