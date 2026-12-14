/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Supremum
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-! Actual measurable rotation skew products with their preserved product law.
This supplies the lower entropy bound only; zero extra fiber entropy is separate. -/
noncomputable section
open MeasureTheory Set
open scoped BigOperators ENNReal
namespace Foundations.Entropy.RotationSkewProduct
variable {X G : Type*} [MeasurableSpace X] [AddCommGroup G] [MeasurableSpace G]
    [MeasurableAdd₂ G] [MeasurableNeg G]

def equiv (P : X ≃ᵐ X) (a : X → G) (ha : Measurable a) : X × G ≃ᵐ X × G where
  toFun z := (P z.1,a z.1+z.2)
  invFun z := (P.symm z.1,-a (P.symm z.1)+z.2)
  left_inv z := by simp
  right_inv z := by simp
  measurable_toFun := (P.measurable.comp measurable_fst).prodMk
    ((ha.comp measurable_fst).add measurable_snd)
  measurable_invFun := (P.symm.measurable.comp measurable_fst).prodMk
    (((ha.comp (P.symm.measurable.comp measurable_fst)).neg).add measurable_snd)

@[simp] theorem equiv_apply (P : X ≃ᵐ X) (a : X → G) (ha : Measurable a) (z : X × G) :
    equiv P a ha z = (P z.1,a z.1+z.2) := rfl

@[simp] theorem equiv_symm_apply (P : X ≃ᵐ X) (a : X → G) (ha : Measurable a) (z : X × G) :
    (equiv P a ha).symm z = (P.symm z.1,-a (P.symm z.1)+z.2) := rfl

theorem preserving (μ : Measure X) [SFinite μ] (ν : Measure G) [SFinite ν]
    [Measure.IsAddLeftInvariant ν] (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ)
    (a : X → G) (ha : Measurable a) :
    MeasurePreserving (equiv P a ha) (μ.prod ν) (μ.prod ν) :=
  hP.skew_product ((ha.comp measurable_fst).add measurable_snd)
    (ae_of_all _ (fun x => map_add_left_eq_self ν (a x)))

def cocycle (P : X ≃ᵐ X) (a : X → G) (n : ℕ) (x : X) : G :=
  ∑ j ∈ Finset.range n, a ((P^[j]) x)

theorem measurable_cocycle (P : X ≃ᵐ X) (a : X → G) (ha : Measurable a) (n : ℕ) :
    Measurable (cocycle P a n) :=
  Finset.measurable_sum _ (fun j _ => ha.comp (P.measurable.iterate j))

theorem iterate_equiv (P : X ≃ᵐ X) (a : X → G) (ha : Measurable a) (n : ℕ) (z : X × G) :
    (equiv P a ha)^[n] z = ((P^[n]) z.1,cocycle P a n z.1 + z.2) := by
  induction n with
  | zero => simp [cocycle]
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,equiv_apply]
    simp only [cocycle,Finset.sum_range_succ,Function.iterate_succ_apply']
    exact Prod.ext rfl (by ac_rfl)

/-- Projection is the actual probability factor onto the original base. -/
theorem base_entropy_le (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure G) [IsProbabilityMeasure ν] (P : X ≃ᵐ X) (a : X → G) (ha : Measurable a) :
    Metric.metricEntropy P μ P.measurable ≤
      Metric.metricEntropy (equiv P a ha) (μ.prod ν) (equiv P a ha).measurable := by
  apply Metric.metricEntropy_factor (equiv P a ha) P (μ.prod ν) μ
    (equiv P a ha).measurable P.measurable Prod.fst measurable_fst
  · simpa using (Measure.map_fst_prod (μ := μ) (ν := ν))
  · intro z
    rfl

/-- The standard circle volume normalized by its actual circumference. -/
def circleProbability (δ : ℝ) [Fact (0 < δ)] : Measure (AddCircle δ) :=
  (ENNReal.ofReal δ)⁻¹ • volume

theorem circleProbability_isProbability (δ : ℝ) [Fact (0 < δ)] :
    IsProbabilityMeasure (circleProbability δ) := by
  constructor
  rw [circleProbability,Measure.smul_apply,smul_eq_mul,AddCircle.measure_univ]
  exact ENNReal.inv_mul_cancel (ENNReal.ofReal_pos.mpr (Fact.out : 0 < δ)).ne' ENNReal.ofReal_ne_top

instance circleProbability_addLeftInvariant (δ : ℝ) [Fact (0 < δ)] :
    Measure.IsAddLeftInvariant (circleProbability δ) := by
  unfold circleProbability
  infer_instance

/-- The normalized circle law and original base law are actually preserved. -/
theorem circle_preserving (μ : Measure X) [IsProbabilityMeasure μ]
    (δ : ℝ) [Fact (0 < δ)] (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ)
    (a : X → AddCircle δ) (ha : Measurable a) :
    MeasurePreserving (equiv P a ha) (μ.prod (circleProbability δ))
      (μ.prod (circleProbability δ)) := by
  letI := circleProbability_isProbability δ
  exact preserving μ (circleProbability δ) P hP a ha

end Foundations.Entropy.RotationSkewProduct
