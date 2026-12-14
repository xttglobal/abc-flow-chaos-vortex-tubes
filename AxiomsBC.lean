/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlowPaper41Release

/-! Kernel axioms of the declarations that carry Theorems B and C of the paper.
Theorem A lives in the separate `ABCFlowPaper1Release` environment; see
`AxiomsA.lean`. The two release entry points must not be imported together.
Run with `lake env lean AxiomsBC.lean` after `lake build`. -/

#print axioms ABCFlow.HyperbolicWide.original_unique_hyperbolic_orbit
#print axioms ABCFlow.KAMCoreIOriginalBox.literal_original_rectangle_unique
#print axioms ABCFlow.KAMCoreIIOriginalBox.literal_original_rectangle_unique
#print axioms ABCFlow.KAM.LiteralSpectralGaps.core_i
#print axioms ABCFlow.KAM.LiteralSpectralGaps.core_ii
#print axioms ABCFlow.KAM.CoreILiteralTwist.exists_literal_twist_and_physical_families
#print axioms ABCFlow.KAM.CoreIILiteralTwist.exists_literal_twist_and_physical_families
#print axioms ABCFlow.BankA.orbit_flow
#print axioms ABCFlow.BankA.orbit_limits
#print axioms ABCFlow.BankA.all_twenty_four_distinct
#print axioms ABCFlow.BankA.distinct_orbits_disjoint
#print axioms ABCFlow.BankAUniformManifoldAngles.all_short_spatial_transversality
#print axioms ABCFlow.BankAUniformManifoldAngles.all_long_spatial_transversality
#print axioms ABCFlow.BankA.symmetryGroup_order
#print axioms ABCFlow.BankA.symmetry_short_long_orbits
#print axioms ABCFlow.BankA.symmetry_orbit_card
#print axioms ABCFlow.BankA.symmetry_stabilizer_card
#print axioms ABCFlow.BankAUniformManifoldAngles.all_short_uniform_manifold_angles
#print axioms ABCFlow.BankASampleAngles.all_short_sample_manifold_angles
#print axioms ABCFlow.BankASampleAngles.all_long_sample_manifold_angles
#print axioms ABCFlow.BankABasinSaturation.basin_iff_saturation
