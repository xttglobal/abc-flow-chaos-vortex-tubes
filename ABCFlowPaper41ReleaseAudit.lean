/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlowPaper41Release
import Lean.Util.CollectAxioms
import Lean.Elab.Command

/-! This inspection command creates no mathematical declaration. Imported
axiom sets are cached by Lean, so each local declaration is checked once
without rebuilding its numerical or analytic proof. -/
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut checked : Nat := 0
  let mut theorems : Nat := 0
  for (name, info) in env.constants.toList do
    let moduleName := match env.getModuleIdxFor? name with
      | some idx => env.header.modules[idx.toNat]!.module
      | none => `ABCFlowPaper41ReleaseAudit
    let external := [`Init, `Lean, `Lake, `Std, `Mathlib, `Batteries, `Qq, `Aesop,
      `ProofWidgets, `ImportGraph, `Plausible, `LeanSearchClient].any (fun p => p.isPrefixOf moduleName)
    if !external then
      if info.isUnsafe then
        throwError "Unsafe mathematical declaration: {name} in {moduleName}"
      let dependencies ← Lean.collectAxioms name
      for dependency in dependencies do
        unless allowed.contains dependency do
          throwError "Unapproved axiom {dependency} used by {name} in {moduleName}"
      checked := checked+1
      match info with
      | .thmInfo _ => theorems := theorems+1
      | _ => pure ()
  if checked == 0 || theorems == 0 then
    throwError "Empty release audit"
  logInfo m!"RELEASE AXIOM AUDIT PASS: {checked} local declarations, {theorems} theorems; standard three only"

#print axioms ABCFlow.BankA.orbit_flow
#print axioms ABCFlow.BankA.orbit_limits
#print axioms ABCFlow.BankA.all_twenty_four_distinct
#print axioms ABCFlow.BankA.distinct_orbits_disjoint
#print axioms ABCFlow.BankAUniformManifoldAngles.all_short_spatial_transversality
#print axioms ABCFlow.BankAUniformManifoldAngles.all_long_spatial_transversality
#print axioms ABCFlow.BankAUniformManifoldAngles.all_short_uniform_manifold_angles
#print axioms ABCFlow.BankASampleAngles.all_short_sample_manifold_angles
#print axioms ABCFlow.BankASampleAngles.all_long_sample_manifold_angles
#print axioms ABCFlow.BankA.symmetryGroup_order
#print axioms ABCFlow.BankA.symmetryGroup_commutes
#print axioms ABCFlow.BankA.symmetry_short_long_orbits
#print axioms ABCFlow.BankA.symmetry_orbit_card
#print axioms ABCFlow.BankA.symmetry_stabilizer_card
#print axioms ABCFlow.BankAInvariantManifolds.chart_analytic
#print axioms ABCFlow.BankAInvariantManifolds.chart_derivative
#print axioms ABCFlow.BankAInvariantManifolds.chart_injective
#print axioms ABCFlow.BankAInvariantManifolds.planeInclusion_range
#print axioms ABCFlow.BankAInvariantManifolds.chart_integer_decay
#print axioms ABCFlow.BankAInvariantManifolds.chart_flow_converges
#print axioms ABCFlow.BankAFlowInvariance.chart_flow_invariant
#print axioms ABCFlow.BankAFlowInvariance.basin_eventually_in_chart
#print axioms ABCFlow.BankABasinSaturation.basin_iff_saturation
#print axioms ABCFlow.HyperbolicWide.original_unique_hyperbolic_orbit
#print axioms ABCFlow.HyperbolicWide.literal_original_interval_unique
#print axioms ABCFlow.KAMCoreIOriginalBox.literal_original_rectangle_unique
#print axioms ABCFlow.KAMCoreIIOriginalBox.literal_original_rectangle_unique
#print axioms ABCFlow.KAMCoreIOriginalBox.literal_actual_target_equation
#print axioms ABCFlow.KAMCoreIIOriginalBox.actual_target_equation
#print axioms ABCFlow.KAMCoreIC0.core_i_physical_orbit_exists
#print axioms ABCFlow.KAMCoreIIC0.core_ii_physical_orbit_exists
#print axioms ABCFlow.CoverDrift.least_period_of_unit_deck_coordinate
#print axioms ABCFlow.KAMCoreIRotation.core_i_rotation_neighborhood_exists
#print axioms ABCFlow.KAMCoreIIRotation.core_ii_rotation_neighborhood_exists
#print axioms ABCFlow.KAM.CoreILiteralTwist.literal_bound
#print axioms ABCFlow.KAM.CoreIILiteralTwist.literal_bound
#print axioms ABCFlow.KAM.LiteralSpectralGaps.core_i
#print axioms ABCFlow.KAM.LiteralSpectralGaps.core_ii
#print axioms ABCFlow.KAM.CoreILiteralTwist.exists_literal_twist_and_physical_families
#print axioms ABCFlow.KAM.CoreIILiteralTwist.exists_literal_twist_and_physical_families
#print axioms ABCFlow.KAM.CoherentPhysicalFamilies
#print axioms ABCFlow.KAM.CoherentPhysicalFamilies.orbitallyStable
