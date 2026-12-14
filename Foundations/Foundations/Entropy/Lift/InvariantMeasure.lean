/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Lift.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Analysis.SpecificLimits.Basic

/-! Actual finite Cesaro averages of probability measures and the return-map
integral defect. All averages have n+1 terms, including the initial measure. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology BigOperators
namespace Foundations.Entropy.Lift

variable {X Y : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    [CompactSpace X] [T2Space X]

def probabilityAverageMeasure (η : ℕ → ProbabilityMeasure X) (n : ℕ) : Measure X :=
  (((n + 1 : ℕ) : ℝ≥0∞)⁻¹) • ∑ k ∈ Finset.range (n + 1), (η k : Measure X)

theorem probabilityAverageMeasure_probability (η : ℕ → ProbabilityMeasure X) (n : ℕ) :
    IsProbabilityMeasure (probabilityAverageMeasure η n) := by
  constructor
  simp only [probabilityAverageMeasure, Measure.smul_apply, Measure.finsetSum_apply,
    measure_univ, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, smul_eq_mul]
  exact ENNReal.inv_mul_cancel (by exact_mod_cast Nat.succ_ne_zero n) (by simp)

def probabilityAverage (η : ℕ → ProbabilityMeasure X) (n : ℕ) : ProbabilityMeasure X :=
  ⟨probabilityAverageMeasure η n, probabilityAverageMeasure_probability η n⟩

theorem probabilityAverage_integral (η : ℕ → ProbabilityMeasure X) (n : ℕ)
    (f : C(X, ℝ)) :
    (∫ x, f x ∂(probabilityAverage η n : Measure X)) =
      (∑ k ∈ Finset.range (n + 1), ∫ x, f x ∂(η k : Measure X)) / (n + 1 : ℕ) := by
  change (∫ x, f x ∂probabilityAverageMeasure η n) = _
  rw [probabilityAverageMeasure, integral_smul_measure,
    integral_finsetSum_measure (fun k _ => continuousTest_integrable (η k : Measure X) f)]
  rw [ENNReal.toReal_inv, ENNReal.toReal_natCast]
  simp only [smul_eq_mul, div_eq_mul_inv, mul_comm]

def pushProbability (P : C(X, X)) (μ : ProbabilityMeasure X) : ProbabilityMeasure X :=
  μ.map P.continuous.measurable.aemeasurable

def iterateProbability (P : C(X, X)) (μ : ProbabilityMeasure X) (n : ℕ) :
    ProbabilityMeasure X := (pushProbability P)^[n] μ

theorem iterateProbability_integral_succ (P : C(X, X)) (μ : ProbabilityMeasure X)
    (f : C(X, ℝ)) (n : ℕ) :
    (∫ x, f x ∂(iterateProbability P μ (n+1) : Measure X)) =
      ∫ x, f (P x) ∂(iterateProbability P μ n : Measure X) := by
  change (∫ x, f x ∂((pushProbability P)^[n+1] μ : Measure X)) = _
  rw [Function.iterate_succ_apply']
  exact integral_map P.continuous.measurable.aemeasurable f.continuous.aestronglyMeasurable

theorem probabilityAverage_integral_defect (P : C(X, X)) (μ : ProbabilityMeasure X)
    (f : C(X, ℝ)) (n : ℕ) :
    (∫ x, f (P x) ∂(probabilityAverage (iterateProbability P μ) n : Measure X)) -
      (∫ x, f x ∂(probabilityAverage (iterateProbability P μ) n : Measure X)) =
    ((∫ x, f x ∂(iterateProbability P μ (n+1) : Measure X)) -
      (∫ x, f x ∂(μ : Measure X))) / (n+1 : ℕ) := by
  change (∫ x, (f.comp P) x ∂(probabilityAverage (iterateProbability P μ) n : Measure X)) - _ = _
  rw [probabilityAverage_integral, probabilityAverage_integral, ← sub_div]
  congr 1
  simp_rw [ContinuousMap.comp_apply, ← iterateProbability_integral_succ]
  rw [← Finset.sum_sub_distrib]
  simpa only [iterateProbability, Function.iterate_zero, id_eq] using
    (Finset.sum_range_sub (fun k => ∫ x, f x ∂(iterateProbability P μ k : Measure X)) (n+1))

theorem probability_integral_norm_le (μ : ProbabilityMeasure X) (f : C(X, ℝ)) :
    ‖∫ x, f x ∂(μ : Measure X)‖ ≤ ‖f‖ := by
  simpa using norm_integral_le_of_norm_le_const
    (μ := (μ : Measure X)) (ae_of_all _ (fun x => f.norm_coe_le_norm x))

theorem probabilityAverage_defect_bound (P : C(X, X)) (μ : ProbabilityMeasure X)
    (f : C(X, ℝ)) (n : ℕ) :
    ‖(∫ x, f (P x) ∂(probabilityAverage (iterateProbability P μ) n : Measure X)) -
      (∫ x, f x ∂(probabilityAverage (iterateProbability P μ) n : Measure X))‖ ≤
    (2 * ‖f‖) / (n+1 : ℕ) := by
  rw [probabilityAverage_integral_defect, norm_div, Real.norm_of_nonneg (Nat.cast_nonneg _)]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  exact (norm_sub_le _ _).trans (by
    linarith [probability_integral_norm_le (iterateProbability P μ (n+1)) f,
      probability_integral_norm_le μ f])

theorem probabilityAverage_defect_tendsto (P : C(X, X)) (μ : ProbabilityMeasure X)
    (f : C(X, ℝ)) :
    Tendsto (fun n =>
      (∫ x, f (P x) ∂(probabilityAverage (iterateProbability P μ) n : Measure X)) -
      (∫ x, f x ∂(probabilityAverage (iterateProbability P μ) n : Measure X)))
      atTop (𝓝 0) := by
  apply squeeze_zero_norm (probabilityAverage_defect_bound P μ f)
  exact (tendsto_const_div_atTop_nhds_zero_nat (2 * ‖f‖)).comp
    (tendsto_add_atTop_nat 1)


variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]

theorem probabilityAverage_map_constant (h : C(X, Y))
    (η : ℕ → ProbabilityMeasure X) (ν : Measure Y)
    (hη : ∀ k, (η k : Measure X).map h = ν) (n : ℕ) :
    (probabilityAverage η n : Measure X).map h = ν := by
  apply Measure.ext
  intro A hA
  rw [Measure.map_apply h.continuous.measurable hA]
  change (probabilityAverageMeasure η n) (h ⁻¹' A) = ν A
  simp only [probabilityAverageMeasure, Measure.smul_apply, Measure.finsetSum_apply,
    smul_eq_mul]
  have hk (k : ℕ) : (η k : Measure X) (h ⁻¹' A) = ν A := by
    rw [← Measure.map_apply h.continuous.measurable hA, hη k]
  simp_rw [hk]
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_assoc,
    ENNReal.inv_mul_cancel (by exact_mod_cast Nat.succ_ne_zero n) (by simp), one_mul]

theorem iterateProbability_map (P : C(X, X)) (Q : Y → Y) (h : C(X, Y))
    (μ : ProbabilityMeasure X) (ν : Measure Y)
    (hQ : MeasurePreserving Q ν ν) (hsemi : Function.Semiconj h P Q)
    (h0 : (μ : Measure X).map h = ν) (n : ℕ) :
    (iterateProbability P μ n : Measure X).map h = ν := by
  induction n with
  | zero => exact h0
  | succ n ih =>
    change ((pushProbability P)^[n+1] μ : Measure X).map h = ν
    rw [Function.iterate_succ_apply']
    change ((iterateProbability P μ n : Measure X).map P).map h = ν
    rw [Measure.map_map h.continuous.measurable P.continuous.measurable,
      hsemi.comp_eq, ← Measure.map_map hQ.measurable h.continuous.measurable,
      ih, hQ.map_eq]

variable [HasOuterApproxClosed X] [HasOuterApproxClosed Y]

/-- Averaging an actual probability lift produces an invariant lift with the
same exact factor law. No ergodicity or invertibility is assumed or concluded. -/
theorem exists_invariant_probability_of_lift
    (P : C(X, X)) (Q : Y → Y) (h : C(X, Y))
    (μ0 : ProbabilityMeasure X) (ν : ProbabilityMeasure Y)
    (hQ : MeasurePreserving Q (ν : Measure Y) (ν : Measure Y))
    (hsemi : Function.Semiconj h P Q)
    (h0 : (μ0 : Measure X).map h = (ν : Measure Y)) :
    ∃ μ : ProbabilityMeasure X,
      MeasurePreserving P (μ : Measure X) (μ : Measure X) ∧
        (μ : Measure X).map h = (ν : Measure Y) := by
  let A : ℕ → ProbabilityMeasure X := probabilityAverage (iterateProbability P μ0)
  obtain ⟨μ, _, hc⟩ := (isCompact_univ : IsCompact (Set.univ : Set (ProbabilityMeasure X))).exists_mapClusterPt
    (f := atTop) (u := A) (by simp)
  have htests (f : C(X, ℝ)) :
      (∫ x, f (P x) ∂(μ : Measure X)) = ∫ x, f x ∂(μ : Measure X) := by
    have hD := (ProbabilityMeasure.continuous_integral_continuousMap (f.comp P)).sub
      (ProbabilityMeasure.continuous_integral_continuousMap f)
    have hcD := MapClusterPt.continuousAt_comp hD.continuousAt hc
    have hzero : (∫ x, f (P x) ∂(μ : Measure X)) -
        (∫ x, f x ∂(μ : Measure X)) = 0 :=
      eq_of_nhds_neBot (hcD.clusterPt.mono (probabilityAverage_defect_tendsto P μ0 f)).neBot
    exact sub_eq_zero.mp hzero
  have hinv : (μ : Measure X).map P = (μ : Measure X) := by
    have heq : (⟨(μ : Measure X).map P, inferInstance⟩ : FiniteMeasure X) =
        ⟨(μ : Measure X), inferInstance⟩ := by
      apply FiniteMeasure.ext_of_forall_integral_eq
      intro f
      change (∫ x, f x ∂(μ : Measure X).map P) = ∫ x, f x ∂(μ : Measure X)
      rw [integral_map P.continuous.measurable.aemeasurable f.continuous.aestronglyMeasurable]
      exact htests f.toContinuousMap
    exact congrArg FiniteMeasure.toMeasure heq
  have hfactor : (μ : Measure X).map h = (ν : Measure Y) := by
    let F : ProbabilityMeasure X → ProbabilityMeasure Y :=
      fun η => η.map h.continuous.measurable.aemeasurable
    have hF : Continuous F := ProbabilityMeasure.continuous_map h.continuous
    have hcF := MapClusterPt.continuousAt_comp hF.continuousAt hc
    have hFA (n : ℕ) : F (A n) = ν := by
      apply ProbabilityMeasure.toMeasure_injective
      exact probabilityAverage_map_constant h (iterateProbability P μ0) (ν : Measure Y)
        (iterateProbability_map P Q h μ0 (ν : Measure Y) hQ hsemi h0) n
    have hlim : Tendsto (F ∘ A) atTop (𝓝 ν) := by
      simpa only [Function.comp_def, hFA] using (tendsto_const_nhds : Tendsto (fun _ : ℕ => ν) atTop (𝓝 ν))
    have heq : F μ = ν := eq_of_nhds_neBot (hcF.clusterPt.mono hlim).neBot
    exact congrArg ProbabilityMeasure.toMeasure heq
  exact ⟨μ, ⟨P.continuous.measurable, hinv⟩, hfactor⟩

/-- An invariant probability on a continuous factor of a compact space has
an actual invariant probability lift. -/
theorem exists_invariant_probability_lift [CompactSpace Y]
    (P : C(X, X)) (Q : Y → Y) (h : C(X, Y)) (hs : Function.Surjective h)
    (ν : Measure Y) [IsProbabilityMeasure ν]
    (hQ : MeasurePreserving Q ν ν) (hsemi : Function.Semiconj h P Q) :
    ∃ μ : Measure X, IsProbabilityMeasure μ ∧ MeasurePreserving P μ μ ∧ μ.map h = ν := by
  obtain ⟨μ0, hμ0, h0⟩ := exists_probability_measure_lift h hs ν
  obtain ⟨μ, hp, hh⟩ := exists_invariant_probability_of_lift P Q h
    ⟨μ0, hμ0⟩ ⟨ν, inferInstance⟩ hQ hsemi h0
  exact ⟨μ, inferInstance, hp, hh⟩

end Foundations.Entropy.Lift
