# Chaos, KAM vortex tubes, and transverse heteroclinic geometry in the equal-parameter ABC flow

Paper: *Chaos, KAM vortex tubes, and transverse heteroclinic geometry in the equal-parameter ABC flow* ([doi:10.5281/zenodo.25175901](https://doi.org/10.5281/zenodo.25175901)).

Julius Chandler, XTT. The results, proofs and Lean formalisation in the paper and in this repository were produced by AI systems in research directed by the author at XTT.

Lean 4 proofs of the three main theorems of the paper for the ABC flow at A = B = C = 1: a uniformly hyperbolic Cantor horseshoe conjugate to the binary shift, with topological entropy greater than 0.01313142, exponentially many periodic streamlines and an ergodic invariant probability of positive entropy (Theorem A); two certified elliptic cores surrounded by KAM vortex tubes, with orbital stability and nonzero mean velocities, and an isolated hyperbolic orbit (Theorem B); and 24 transverse heteroclinic trajectories with uniform and sharp angle bounds (Theorem C). Validated enclosures and polynomial certificates are produced by external programs; Lean checks every bound they supply and its use in the analytic constructions.

## Build

```sh
lake exe cache get
lake build
lake env lean AxiomsA.lean
lake env lean AxiomsBC.lean
```

The proofs form two separately certified Lean environments with the entry points `ABCFlowPaper1Release.lean` (Theorem A) and `ABCFlowPaper41Release.lean` (Theorems B and C). They share the field and flow developments but contain two different declarations named `ABCFlow.CompactReturnData`, so they cannot be imported into one file. `lake build` builds both entry points: 19,706 modules, most of them generated certificate data, in 28,363 jobs including the dependencies; expect about 100 CPU-hours. `AxiomsA.lean` and `AxiomsBC.lean` are not part of the default target; each prints the axioms used by the theorems of its environment in the table below. The exhaustive audits `ABCFlowPaper1ReleaseAudit.lean` and `ABCFlowPaper41ReleaseAudit.lean` check every declaration of the project and of `Foundations` in each environment and fail unless each uses only `propext`, `Classical.choice` and `Quot.sound`:

```sh
lake env lean -j1 -DElab.async=false ABCFlowPaper1ReleaseAudit.lean
lake env lean -j1 -DElab.async=false ABCFlowPaper41ReleaseAudit.lean
```

`Foundations/` holds the modules of the `Foundations` Lake package (dynamics, entropy, geometry and optimization) that the project imports. To replay the proofs in the Lean kernel after the build, run `lake env leanchecker -v` on the modules, for example `lake env leanchecker -v Foundations`. `leanchecker` replays the modules it is given in parallel, each with its own copy of its imports, so a full replay has to be split into runs that fit in memory; `VERIFY.md` describes the split used and records the verification of this repository: build, axioms and kernel replay.

## Results

Section and appendix references are to the paper, whose Appendix H maps the same results to these declarations. All declarations in the table are in the namespace `ABCFlow`.

### Theorem A: hyperbolic chaos and physical-time complexity (environment `ABCFlowPaper1Release`)

| Result in the paper | Lean declaration | File |
|---|---|---|
| Theorem A.1: Cantor conjugacy of the induced return map with the binary shift, compact flow tube with hyperbolic splitting, and topological entropy > 0.01313142 | `ActualHorseshoeRelease.cantor_flow_horseshoe` | `ActualHorseshoeIntegration.lean` |
| Theorem A.1: the full-section flow tube is uniformly hyperbolic | `ActualHorseshoeRelease.fullSectionTube_uniformly_hyperbolic` | `ActualHorseshoeIntegration.lean` |
| Theorem A.1, direct entropy bound: h_top(φ_1) > 0.01313142 | `entropy_gt_01313142` | `ABCFlow/CertifiedConsequences.lean` |
| Theorem A.2, least-period count of geometrically distinct periodic streamlines | `ExponentialStreamlines.exists_many_streamlines_with_least_period` | `ABCFlow/LeastPeriodStreamlineCount.lean` |
| Theorem A.2, lower exponential growth rate > 0.00887226 in physical time | `ExponentialStreamlines.eventually_least_period_rate_00887226` | `ABCFlow/LeastPeriodStreamlineCount.lean` |
| Theorem A.2: every closed symbolic word gives a periodic streamline with its lattice displacement and drift, and no nonzero period on the universal cover | `exists_certified_periodic_drift` | `ABCFlow/CertifiedConsequences.lean` |
| Theorem A.3: an invariant ergodic probability of the real flow on the full-section tube with time-one metric entropy > 0.01313139 | `PhysicalClassicalEntropy.certified_ergodic_physical_entropy` | `ABCFlow/PhysicalClassicalEntropy.lean` |

### Theorems B and C (environment `ABCFlowPaper41Release`)

| Result in the paper | Lean declaration | File |
|---|---|---|
| Theorem B.2: unique hyperbolic shooting orbit, period and spectrum | `HyperbolicWide.original_unique_hyperbolic_orbit` | `ABCFlow/HyperbolicWideUniqueness.lean` |
| Theorem B.3, core i: exact rectangle uniqueness | `KAMCoreIOriginalBox.literal_original_rectangle_unique` | `ABCFlow/CoreIOriginalBoxStatement.lean` |
| Theorem B.3, core ii: exact rectangle uniqueness | `KAMCoreIIOriginalBox.literal_original_rectangle_unique` | `ABCFlow/CoreIIOriginalBoxStatement.lean` |
| §4, nonresonance bounds for cores i and ii | `KAM.LiteralSpectralGaps.core_i`, `KAM.LiteralSpectralGaps.core_ii` | `ABCFlow/KAMLiteralSpectralGaps.lean` |
| Theorems B and B.1, core i: the certified orbit with its period and spectrum, literal twist, physical KAM families and orbital stability, in one existence statement | `KAM.CoreILiteralTwist.exists_literal_twist_and_physical_families` | `ABCFlow/KAMCoreILiteralTwist.lean` |
| Theorems B and B.1, core ii: the same for core ii | `KAM.CoreIILiteralTwist.exists_literal_twist_and_physical_families` | `ABCFlow/KAMCoreIILiteralTwist.lean` |
| Theorems C and C.1: the 24 trajectories are flow orbits from one equilibrium to another, pairwise distinct and disjoint | `BankA.orbit_flow`, `BankA.orbit_limits`, `BankA.all_twenty_four_distinct`, `BankA.distinct_orbits_disjoint` | `ABCFlow/BankATorusTrajectories.lean` |
| Theorem C: the unstable and stable manifolds meet transversely at every interior point of every short and long trajectory, including lifts | `BankAUniformManifoldAngles.all_short_spatial_transversality`, `BankAUniformManifoldAngles.all_long_spatial_transversality` | `ABCFlow/BankAUniformManifoldAngles.lean` |
| Theorem C: the affine symmetry group has order 24 | `BankA.symmetryGroup_order` | `ABCFlow/BankASymmetryGroup.lean` |
| Theorem C: the group acts transitively on the short and on the long trajectories, with orbits of 12 and stabilizers of order 2 | `BankA.symmetry_short_long_orbits`, `BankA.symmetry_orbit_card`, `BankA.symmetry_stabilizer_card` | `ABCFlow/BankASymmetryArcs.lean` |
| Theorem C: sin θ ≥ √2/4 along every short trajectory | `BankAUniformManifoldAngles.all_short_uniform_manifold_angles` | `ABCFlow/BankAUniformManifoldAngles.lean` |
| Theorems C and C.1: sharp angle intervals at the exact rational sample parameters (about 77.69173079° short, 15.26729644° long) | `BankASampleAngles.all_short_sample_manifold_angles`, `BankASampleAngles.all_long_sample_manifold_angles` | `ABCFlow/BankASampleAngles.lean` |
| Appendix F: the full stable or unstable basin is the flow saturation of the analytic endpoint disk | `BankABasinSaturation.basin_iff_saturation` | `ABCFlow/BankABasinSaturation.lean` |

The two release audit files also print the axioms of 83 declarations (Theorem A environment) and 42 declarations (Theorems B and C environment), including those in the tables.

## Input data

`data/` holds the two input files that Appendix A of the paper cites:

- `data/03_covering.json`, the covering data: hexadecimal centers and exit/entry vectors of the eight rectangles (SHA-256 `985c4c58e0d89109aef499e05e7eae7cf2ef66a66e6ce9d237e7ddc1723bb4bf`, as printed in Appendix A);
- `data/declared_brackets.json`, the common per-edge flight-time brackets (SHA-256 `6cb7793eb3c5837f41a9fdca8e332a2f1d571c99c1871e5d3c9095d2ce32bf1e`).

The Lean build does not read these files.

## Third-party code

`Foundations/Foundations/Optimization/Stationary.lean` takes its Cesàro existence and minimum-ratio arguments from `CRNT/LinearAlgebra/PerronFrobenius.lean` in [crnt-lean](https://github.com/marpaia/crnt-lean) by Mike Arpaia, at commit `99137993e729c8add247388718a22a0e0f393dab`, under the MIT License. The file keeps its notice; the licence text is in `LICENSE-CRNT` beside it.

## Versions

- Lean toolchain: `leanprover/lean4:v4.32.0`
- mathlib: commit `81a5d257c8e410db227a6665ed08f64fea08e997`

## Licence

Apache 2.0; see `LICENSE`, except `Foundations/Foundations/Optimization/Stationary.lean`, which is under the MIT License (see Third-party code).
