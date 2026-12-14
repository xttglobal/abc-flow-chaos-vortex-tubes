/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitSlabMeasure

/-! Actual roof-mean equality and normalized tower/strip measure transfer. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.UnitSlab
open IntegerRoofTower
variable {X : Type*} [MeasurableSpace X]

theorem realRoof_integrable (μ : Measure X) [IsFiniteMeasure μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C) :
    Integrable τ μ := by
  apply (integrable_const C).mono' hτ.aestronglyMeasurable
  exact ae_of_all _ (fun x => by rw [Real.norm_eq_abs,abs_of_nonneg (by linarith [hpos x])]; exact hC x)

theorem realRoof_mean_bounds (μ : Measure X) [IsProbabilityMeasure μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C) :
    1 ≤ (∫ x, τ x ∂μ) ∧ (∫ x, τ x ∂μ) ≤ C := by
  have hi := realRoof_integrable μ τ hτ hpos C hC
  constructor
  · simpa using integral_mono (integrable_const (1 : ℝ)) hi hpos
  · simpa using integral_mono hi (integrable_const C) hC

/-- Mass of the actual real strip is its actual roof integral. -/
theorem rawStripMeasure_mass (μ : Measure X) [IsFiniteMeasure μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hi : Integrable τ μ) (hpos : ∀ x, 0 ≤ τ x) :
    rawStripMeasure μ τ univ = ENNReal.ofReal (∫ x, τ x ∂μ) := by
  have hm := congrArg (fun ν : Measure (X × ℝ) => ν univ) (rawStripMeasure_map_coe μ τ hτ)
  rw [Measure.map_apply measurable_subtype_coe MeasurableSet.univ,preimage_univ,
    Measure.restrict_apply_univ,Measure.prod_apply (measurable_strip τ hτ)] at hm
  rw [hm]
  change (∫⁻ x, volume (Ico (0 : ℝ) (τ x)) ∂μ) = _
  simp_rw [Real.volume_Ico,sub_zero]
  exact (ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ hpos)).symm

/-- Equality of the induced integer-roof mean and the original real-roof mean,
derived from the raw measure transfer before normalization. -/
theorem roof_mean_eq (μ : Measure X) [IsProbabilityMeasure μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C) :
    (∫ z, (roof τ z : ℝ) ∂(μ.prod (RotationSkewProduct.circleProbability 1))) = ∫ x, τ x ∂μ := by
  letI := RotationSkewProduct.circleProbability_isProbability 1
  have hm := (coordinates_preserving_raw μ τ hτ hpos).measure_preimage (s := (univ : Set (Strip τ))) MeasurableSet.univ
  simp only [Set.preimage_univ] at hm
  rw [towerMeasure_mass _ _ (measurable_roof τ hτ) ⌈C⌉₊ (roof_bound τ C hC),
    rawStripMeasure_mass μ τ hτ (realRoof_integrable μ τ hτ hpos C hC)
      (fun x => by linarith [hpos x])] at hm
  have hn : 0 ≤ ∫ z, (roof τ z : ℝ) ∂(μ.prod (RotationSkewProduct.circleProbability 1)) :=
    integral_nonneg (fun _ => Nat.cast_nonneg _)
  have hr : 0 ≤ ∫ x, τ x ∂μ := integral_nonneg (fun x => show 0 ≤ τ x from zero_le_one.trans (hpos x))
  have he := congrArg ENNReal.toReal hm
  simpa only [ENNReal.toReal_ofReal hn,ENNReal.toReal_ofReal hr] using he

/-- Literal normalized strip probability, using the original real roof integral. -/
def stripProbability (μ : Measure X) (τ : X → ℝ) : Measure (Strip τ) :=
  (ENNReal.ofReal (∫ x, τ x ∂μ))⁻¹ • rawStripMeasure μ τ

theorem coordinates_preserving (μ : Measure X) [IsProbabilityMeasure μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C) :
    MeasurePreserving (coordinates τ)
      (probability (μ.prod (RotationSkewProduct.circleProbability 1)) (roof τ))
      (stripProbability μ τ) := by
  refine ⟨(coordinates τ).measurable,?_⟩
  rw [probability,Measure.map_smul,roof_mean_eq μ τ hτ hpos C hC,
    (coordinates_preserving_raw μ τ hτ hpos).map_eq]
  rfl

theorem stripProbability_isProbability (μ : Measure X) [IsProbabilityMeasure μ] (τ : X → ℝ)
    (hτ : Measurable τ) (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C) :
    IsProbabilityMeasure (stripProbability μ τ) := by
  constructor
  rw [stripProbability,Measure.smul_apply,smul_eq_mul,
    rawStripMeasure_mass μ τ hτ (realRoof_integrable μ τ hτ hpos C hC)
      (fun x => by linarith [hpos x])]
  have hp : 0 < ∫ x, τ x ∂μ := lt_of_lt_of_le zero_lt_one (realRoof_mean_bounds μ τ hτ hpos C hC).1
  exact ENNReal.inv_mul_cancel (ENNReal.ofReal_pos.mpr hp).ne' ENNReal.ofReal_ne_top

end Foundations.Entropy.UnitSlab
