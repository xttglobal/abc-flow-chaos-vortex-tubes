/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FullSectionFactor
import ABCFlow.EntropyConstants
import Foundations.Entropy.Markov.Ergodic.Parry
import Foundations.Entropy.Metric.ParryEntropy
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! The actual Parry probability measure on the manuscript's eight-state SFT.
The declared edge-bound observable has mean `EntropyConstants.meanTime`.
This does not construct a measure on the physical section or invoke Abramov.
The physical invariant lift and suspension entropy formula remain separate. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
noncomputable section
open MeasureTheory Foundations.Entropy
open scoped BigOperators
namespace ABCFlow.ParrySectionMeasure

def edge (i j : Fin 8) : Prop :=
  ∃ e : Fin 9, Geometry.source e = i ∧ Geometry.target e = j

theorem edge_iff (i j : Fin 8) : edge i j ↔ Renewal.adjacency i j = 1 := by
  fin_cases i <;> fin_cases j <;>
    norm_num [edge, Geometry.source, Geometry.target, Renewal.adjacency, Fin.exists_fin_succ] <;>
    decide +kernel

theorem root_pos : 0 < EntropyConstants.root :=
  lt_trans (by norm_num) EntropyConstants.root_gt_one

def data : Markov.Data (Fin 8) :=
  Markov.renewalData EntropyConstants.root root_pos EntropyConstants.root_equation

theorem forbidden (i j : Fin 8) (h : ¬ edge i j) : data.P i j = 0 := by
  have hz := (Renewal.adjacency_zero_one i j).resolve_right (fun he => h ((edge_iff i j).mpr he))
  simp [data, Markov.renewalData, Markov.parryData,
    Foundations.Optimization.parryTransition, hz]

/-- Its type is the existing manuscript SFT, not a new symbolic model. -/
def law : Measure FullSectionFactor.admissible := data.subshiftLaw edge

instance law_probability : IsProbabilityMeasure law :=
  data.subshiftLaw_isProbability edge forbidden

theorem law_ergodic : Ergodic FullSectionFactor.symbolicShift law := by
  exact Markov.Ergodic.parry_subshiftLaw_ergodic _ Renewal.adjacency_nonneg
    _ root_pos _ _ (Renewal.right_pos root_pos) (Renewal.left_pos root_pos)
    (Renewal.right_equation EntropyConstants.root_equation)
    (Renewal.left_equation root_pos EntropyConstants.root_equation) (Renewal.pairing root_pos)
    Renewal.adjacency_irreducible edge forbidden

/-- The measurable equivalence uses exactly the manuscript shift function. -/
def shiftEquiv : FullSectionFactor.admissible ≃ᵐ FullSectionFactor.admissible :=
  Metric.subshiftEquiv edge

theorem shiftEquiv_eq : (shiftEquiv : FullSectionFactor.admissible → _) =
    FullSectionFactor.symbolicShift := rfl

theorem law_entropy : Metric.metricEntropy shiftEquiv law shiftEquiv.measurable =
    ENNReal.ofReal (Real.log EntropyConstants.root) := by
  exact Metric.parry_subshift_metricEntropy _ Renewal.adjacency_nonneg Renewal.adjacency_zero_one
    _ root_pos _ _ (Renewal.right_pos root_pos) (Renewal.left_pos root_pos)
    (Renewal.right_equation EntropyConstants.root_equation)
    (Renewal.left_equation root_pos EntropyConstants.root_equation) (Renewal.pairing root_pos)
    edge forbidden

def edgeCylinder (e : Fin 9) : Set FullSectionFactor.admissible :=
  {x | x.val 0 = Geometry.source e ∧ x.val 1 = Geometry.target e}

theorem edgeCylinder_measurable (e : Fin 9) : MeasurableSet (edgeCylinder e) := by
  apply MeasurableSet.inter
  · exact ((measurable_pi_apply 0).comp measurable_subtype_coe) (measurableSet_singleton _)
  · exact ((measurable_pi_apply 1).comp measurable_subtype_coe) (measurableSet_singleton _)

theorem edgeCylinder_mass (e : Fin 9) :
    law (edgeCylinder e) = ENNReal.ofReal (Renewal.edgeWeight EntropyConstants.root e) := by
  have h := data.subshiftLaw_cyl edge forbidden 0 1 ![Geometry.source e, Geometry.target e]
  have hw := Markov.renewal_edge_mass EntropyConstants.root root_pos
    EntropyConstants.root_equation e
  change data.pi (Geometry.source e) * data.P (Geometry.source e) (Geometry.target e) = _ at hw
  change data.subshiftLaw edge {x | x.val 0 = Geometry.source e ∧ x.val 1 = Geometry.target e} = _
  simpa [Markov.cyl, Fin.forall_fin_two, Markov.blockWeight, hw] using h

def declaredRoof (x : FullSectionFactor.admissible) : ℝ :=
  ∑ e : Fin 9, (edgeCylinder e).indicator (fun _ => Geometry.upperTime e) x

theorem declaredRoof_integrable : Integrable declaredRoof law := by
  apply integrable_finsetSum
  intro e _
  exact (integrable_const _).indicator (edgeCylinder_measurable e)

theorem declaredRoof_mean : ∫ x, declaredRoof x ∂law = EntropyConstants.meanTime := by
  unfold declaredRoof
  rw [integral_finsetSum _ (fun e _ =>
    (integrable_const _).indicator (edgeCylinder_measurable e))]
  simp_rw [integral_indicator_const _ (edgeCylinder_measurable _),
    Measure.real, edgeCylinder_mass,
    ENNReal.toReal_ofReal (Renewal.edgeWeight_nonneg root_pos _), smul_eq_mul]
  rw [Renewal.weighted_roof root_pos EntropyConstants.root_equation]
  rw [← EntropyConstants.selfTime_eq_declared, ← EntropyConstants.longTime_eq_declared]
  rfl

end ABCFlow.ParrySectionMeasure

