/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlowPaper1Release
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
      | none => `ABCFlowPaper1ReleaseAudit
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

#print axioms ABCFlow.fullShiftClaim
#print axioms ABCFlow.entropyClaim
#print axioms ABCFlow.certifiedReturnSystem
#print axioms ABCFlow.ActualHorseshoeRelease.cantor_flow_horseshoe
#print axioms ABCFlow.ActualHorseshoeRelease.binaryConjugacy
#print axioms ABCFlow.ActualHorseshoeRelease.fullSectionConjugacy
#print axioms ABCFlow.ActualHorseshoeRelease.fullSectionConjugacy_semiconj
#print axioms ABCFlow.ActualHorseshoeRelease.fullSectionTube_uniformly_hyperbolic
#print axioms ABCFlow.ActualHorseshoeRelease.periodic_streamlines_at_certified_rate
#print axioms ABCFlow.AllActualConeBounds.actual_derivative_encloses
#print axioms ABCFlow.AllActualConeBounds.algebra
#print axioms ABCFlow.entropy_gt_01313142
#print axioms ABCFlow.entropy_ge_perron_rate
#print axioms ABCFlow.certifiedFlowTube_entropy_gt
#print axioms ABCFlow.fullSectionTube_entropy_gt_01313142
#print axioms ABCFlow.exists_certified_periodic_drift
#print axioms ABCFlow.DistinctStreamlines.exists_infinite_periodic_family
#print axioms ABCFlow.PeriodicWordCounting.Realization.primitive_classification
#print axioms ABCFlow.PeriodicWordCounting.Realization.least_period_of_primitive
#print axioms ABCFlow.FullSectionFactor.invariantSet_compact
#print axioms ABCFlow.FullSectionFactor.mem_invariantSet_iff
#print axioms ABCFlow.FullSectionFactor.returnMap
#print axioms ABCFlow.FullSectionFactor.returnTime_continuous
#print axioms ABCFlow.FullSectionFactor.return_firstReturn
#print axioms ABCFlow.FullSectionFactor.returnMap_eq_flow
#print axioms ABCFlow.FullSectionFactor.code_continuous
#print axioms ABCFlow.FullSectionFactor.code_surjective
#print axioms ABCFlow.FullSectionFactor.code_semiconj
#print axioms ABCFlow.FullSectionEntropy.entropy_ge_log_root
#print axioms ABCFlow.certified_induced_invariantSet_eq_full_inter_N0
#print axioms ABCFlow.PeriodicReturnCounting.exists_many_orbits_with_least_return_period
#print axioms ABCFlow.ExponentialStreamlines.exists_many_streamlines_with_least_period
#print axioms ABCFlow.ExponentialStreamlines.eventually_exponential_least_period
#print axioms ABCFlow.ExponentialStreamlines.eventually_least_period_rate_00887226
#print axioms ABCFlow.FullSectionFactor.flowTube_compact
#print axioms ABCFlow.FullSectionFactor.flowTube_image_eq
#print axioms ABCFlow.FullSectionFactor.mem_flowTube_iff
#print axioms ABCFlow.ActualEntryMargin.all_nine_entry_strip
#print axioms ABCFlow.ActualLeg1ExitMargin.all_nine_original_exit_margins
#print axioms ABCFlow.HistoricalCrossingSpeed.original_crossing_speed
#print axioms ABCFlow.HistoricalHeightMargins.poststart_height
#print axioms ABCFlow.HistoricalHeightMargins.prewindow_height
#print axioms ABCFlow.legWindows_analytic_firstReturn_neighborhood
#print axioms ABCFlow.legWindows_neighborhood_previous_unique
#print axioms ABCFlow.Clearance.N0_field_speed
#print axioms ABCFlow.Clearance.field_speed_uniform
#print axioms ABCFlow.rectangles_euclidean_separation
#print axioms ABCFlow.certified_window_field_speed_gt_109
#print axioms ABCFlow.certified_return_field_speed_gt_109
#print axioms ABCFlow.EntropyPrintedIntervals.root_printed_bounds
#print axioms ABCFlow.EntropyPrintedIntervals.log_root_printed_lower
#print axioms ABCFlow.EntropyPrintedIntervals.log_root_printed_upper
#print axioms ABCFlow.EntropyPrintedIntervals.rate_printed_bounds
#print axioms ABCFlow.EntropyConstants.meanTime_le
#print axioms ABCFlow.SharpBlockEntropy.parry_expression_lt_block_rate
#print axioms ABCFlow.ParrySectionMeasure.law_ergodic
#print axioms ABCFlow.ParrySectionMeasure.law_entropy
#print axioms ABCFlow.ParrySectionMeasure.edgeCylinder_mass
#print axioms ABCFlow.ParrySectionMeasure.declaredRoof_mean
#print axioms ABCFlow.PhysicalParryRoof.certified_physical_roof_entropy_comparison
#print axioms ABCFlow.PhysicalErgodicParry.certified_ergodic_parry_roof_entropy
#print axioms ABCFlow.PhysicalSuspensionMeasure.certified_section_and_flow_probabilities
#print axioms ABCFlow.PhysicalSuspensionMeasure.normalizedFlowMeasure_eq
#print axioms ABCFlow.PhysicalSuspensionMeasure.normalizedFlowMeasure_spec
#print axioms ABCFlow.PhysicalFlowErgodic.certified_ergodic_section_and_flow
#print axioms ABCFlow.PhysicalFlowErgodic.normalizedFlowMeasure_ergodic
#print axioms ABCFlow.PhysicalFlowErgodic.normalizedFlowMeasure_aeconst
#print axioms ABCFlow.HalfOpenSuspension.stripEquiv
#print axioms ABCFlow.HalfOpenSuspension.stripTimeMap_measurable
#print axioms ABCFlow.HalfOpenSuspension.stripEquiv_preserving
#print axioms ABCFlow.HalfOpenSuspension.stripTimeMap_preserving
#print axioms ABCFlow.ClosedSuspension.seamRel_iff_point_eq
#print axioms ABCFlow.ClosedSuspension.suspensionHomeomorph
#print axioms ABCFlow.ClosedSuspension.suspensionFlow_conjugacy
#print axioms ABCFlow.ClosedSuspension.suspensionFlow_returnClock
#print axioms ABCFlow.PhysicalAbramov.metricEntropy_strip
#print axioms ABCFlow.PhysicalAbramov.metricEntropy_tube
#print axioms ABCFlow.PhysicalAbramov.metricEntropy_flow
#print axioms Foundations.Entropy.Metric.metricEntropy_le_coverEntropy
#print axioms ABCFlow.PhysicalGoodwyn.entropy_quotient_le_tube
#print axioms ABCFlow.PhysicalGoodwyn.metricEntropy_flow_le
#print axioms ABCFlow.PhysicalClassicalEntropy.metricEntropy_flow_ge_declared_rate
#print axioms ABCFlow.PhysicalClassicalEntropy.certified_ergodic_physical_entropy
