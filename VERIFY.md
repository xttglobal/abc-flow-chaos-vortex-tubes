# Verification record

Checked on 12 and 13 December 2026 from a clean copy (no build cache), with Lean 4.32.0 and mathlib `81a5d257c8e410db227a6665ed08f64fea08e997`.

## Sources

SHA-256 of the sorted list of SHA-256 sums of every `.lean` file, the lakefile, `lake-manifest.json` and `lean-toolchain`: `5b17a0fa8fffdee4531b2fd34238885f0a6c6c08606b0dad56131197f49f5a5c`. To reproduce, run this at the repository root:

```sh
find . -path ./.lake -prune -o -type f \( -name '*.lean' -o -name 'lakefile.*' -o -name 'lake-manifest.json' -o -name 'lean-toolchain' \) -print0 | LC_ALL=C sort -z | xargs -0 sha256sum | sha256sum
```

The digest covers 19,716 files: the 19,587 `.lean` files of the project, `AxiomsA.lean`, `AxiomsBC.lean`, the 121 `.lean` files of `Foundations/`, and the three configuration files of each of the two packages. `Foundations/` holds the modules of the Foundations library that the two entry points import.

The checks below were run on these sources before their comments were finalised (source digest `618750b6534f2a46b0a3dbd67770eaf7182779a77c48d17a46da92dee34f5fcf`). The two trees have the same code and the same configuration files. They differ only in comments, in the copyright header, and in the removal of `#print axioms` and `#eval IO.println` commands, which printed build output and add no declarations; a comparison of the two trees with comments blanked out confirms this.

## Build

`lake build` succeeded (28,363 jobs, including the dependencies). It builds both entry points, `ABCFlowPaper1Release` and `ABCFlowPaper41Release`. The Lean kernel checks every declaration as it is compiled; no source file disables that check (no `debug.skipKernelTC`, `implemented_by` or `@[extern]`). The proof files define no tactics, elaborators or macros; the only metaprogramming is the `run_cmd` in the two audit files, which reads the environment.

## Axioms

`lake env lean AxiomsA.lean` reports that all 7 declarations listed there depend only on `propext`, `Classical.choice` and `Quot.sound`:

```
'ABCFlow.ActualHorseshoeRelease.cantor_flow_horseshoe' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.ActualHorseshoeRelease.fullSectionTube_uniformly_hyperbolic' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.entropy_gt_01313142' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.ExponentialStreamlines.exists_many_streamlines_with_least_period' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.ExponentialStreamlines.eventually_least_period_rate_00887226' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.exists_certified_periodic_drift' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.PhysicalClassicalEntropy.certified_ergodic_physical_entropy' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
```

`lake env lean AxiomsBC.lean` reports the same for all 21 declarations listed there:

```
'ABCFlow.HyperbolicWide.original_unique_hyperbolic_orbit' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.KAMCoreIOriginalBox.literal_original_rectangle_unique' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.KAMCoreIIOriginalBox.literal_original_rectangle_unique' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.KAM.LiteralSpectralGaps.core_i' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.KAM.LiteralSpectralGaps.core_ii' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.KAM.CoreILiteralTwist.exists_literal_twist_and_physical_families' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.KAM.CoreIILiteralTwist.exists_literal_twist_and_physical_families' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.BankA.orbit_flow' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankA.orbit_limits' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankA.all_twenty_four_distinct' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankA.distinct_orbits_disjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankAUniformManifoldAngles.all_short_spatial_transversality' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.BankAUniformManifoldAngles.all_long_spatial_transversality' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.BankA.symmetryGroup_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankA.symmetry_short_long_orbits' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankA.symmetry_orbit_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankA.symmetry_stabilizer_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankAUniformManifoldAngles.all_short_uniform_manifold_angles' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'ABCFlow.BankASampleAngles.all_short_sample_manifold_angles' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankASampleAngles.all_long_sample_manifold_angles' depends on axioms: [propext, Classical.choice, Quot.sound]
'ABCFlow.BankABasinSaturation.basin_iff_saturation' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The release audits, `lake env lean -j1 -DElab.async=false ABCFlowPaper1ReleaseAudit.lean` and `... ABCFlowPaper41ReleaseAudit.lean`, check every declaration of the project and of `Foundations` in each environment and report:

```
RELEASE AXIOM AUDIT PASS: 1092992 local declarations, 1019670 theorems; standard three only   (ABCFlowPaper1Release)
RELEASE AXIOM AUDIT PASS: 272542 local declarations, 212870 theorems; standard three only   (ABCFlowPaper41Release)
```

## Kernel replay

All 19,706 project modules (every `.olean` the build produced for the `ABCFlow`, `Foundations` and top-level libraries) were replayed in the Lean kernel with `lake env leanchecker -v`. Every run exited with code 0, and for every run the list of replayed modules was compared with the modules it was given: together they cover all 19,706 modules, with none missing.

`leanchecker` replays the modules it is given in parallel, each with its own copy of its imported environment, so the modules were split into 52 runs to fit in memory: one module prefix per `ABCFlow` group plus `Foundations` (4 runs, 18,032 modules), then explicit module names (48 runs, 1,674 modules; the 68 modules that import almost the whole `ABCFlowPaper1Release` environment, including `ABCFlowPaper1Release` itself, at most two per run).

## Source scan

Outside comments and string literals, the `.lean` sources, including `Foundations/`, contain no `sorry`, `admit`, `axiom` declaration, `native_decide`, `implemented_by`, `@[extern]`, `unsafe` or `opaque`.

## Notes

`data/` holds the covering data and flight-time brackets cited in Appendix A of the paper. The Lean build does not read them.
