/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitSlabNormalization
import Foundations.Entropy.Suspension.UnitSlabDynamics
import Foundations.Entropy.Suspension.IntegerTowerEntropy
import Foundations.Entropy.Metric.CircleEntropy

/-! The full entropy formula for the literal unit-time map of a bounded real
roof at least one, under the original normalized product-strip measure. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.UnitSlab
variable {X : Type*} [MeasurableSpace X]
local instance : IsProbabilityMeasure (RotationSkewProduct.circleProbability 1) :=
  RotationSkewProduct.circleProbability_isProbability 1

theorem baseMap_preserving (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ) (τ : X → ℝ) (hτ : Measurable τ) :
    MeasurePreserving (baseMap P τ hτ) (μ.prod (RotationSkewProduct.circleProbability 1))
      (μ.prod (RotationSkewProduct.circleProbability 1)) :=
  RotationSkewProduct.circle_preserving μ 1 P hP _ _

theorem baseMap_entropy (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ) (τ : X → ℝ) (hτ : Measurable τ) :
    Metric.metricEntropy (baseMap P τ hτ) (μ.prod (RotationSkewProduct.circleProbability 1))
      (baseMap P τ hτ).measurable = Metric.metricEntropy P μ P.measurable :=
  RotationSkewProduct.metricEntropy_circle 1 μ P hP _ _

/-- Full ENNReal entropy identity: the denominator is the actual real-roof mean.
Neither base nor time-one ergodicity is assumed; infinite entropy is included. -/
theorem metricEntropy_unitMap (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ) (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C) :
    letI := stripProbability_isProbability μ τ hτ hpos C hC
    Metric.metricEntropy (unitMap P τ hτ hpos) (stripProbability μ τ)
      (unitMap P τ hτ hpos).measurable =
      ENNReal.ofReal (1/(∫ x, τ x ∂μ)) * Metric.metricEntropy P μ P.measurable := by
  letI := RotationSkewProduct.circleProbability_isProbability 1
  letI := stripProbability_isProbability μ τ hτ hpos C hC
  let ν := μ.prod (RotationSkewProduct.circleProbability 1)
  let R := baseMap P τ hτ
  let U := IntegerRoofTower.equiv R (roof τ) (measurable_roof τ hτ) (roof_pos τ hpos)
  letI := IntegerRoofTower.probability_isProbability ν (roof τ) (measurable_roof τ hτ)
    (roof_pos τ hpos) ⌈C⌉₊ (roof_bound τ C hC)
  have hc : Function.Semiconj (coordinates τ) U (unitMap P τ hτ hpos) := by
    intro z
    simp only [unitMap,MeasurableEquiv.trans_apply,MeasurableEquiv.symm_apply_apply]
    rfl
  have he := Metric.metricEntropy_conjugacy U (unitMap P τ hτ hpos)
    (IntegerRoofTower.probability ν (roof τ)) (stripProbability μ τ)
    U.measurable (unitMap P τ hτ hpos).measurable (coordinates τ)
    (coordinates_preserving μ τ hτ hpos C hC).map_eq hc
  rw [← he]
  change Metric.metricEntropy (IntegerRoofTower.equiv R (roof τ) (measurable_roof τ hτ)
    (roof_pos τ hpos)) (IntegerRoofTower.probability ν (roof τ)) _ = _
  rw [IntegerRoofTower.metricEntropy_tower ν R (baseMap_preserving μ P hP τ hτ)
    (roof τ) (measurable_roof τ hτ) (roof_pos τ hpos) ⌈C⌉₊ (roof_bound τ C hC)]
  rw [roof_mean_eq μ τ hτ hpos C hC,baseMap_entropy μ P hP τ hτ]

/-- Consumer for an independently supplied map satisfying the literal unit-step formula. -/
theorem metricEntropy_unitFormula (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ) (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) (C : ℝ) (hC : ∀ x, τ x ≤ C)
    (F : Strip τ → Strip τ) (hF : Measurable F)
    (hformula : ∀ z, (F z).val = if z.val.2+1 < τ z.val.1 then (z.val.1,z.val.2+1)
      else (P z.val.1,z.val.2+1-τ z.val.1)) :
    letI := stripProbability_isProbability μ τ hτ hpos C hC
    Metric.metricEntropy F (stripProbability μ τ) hF =
      ENNReal.ofReal (1/(∫ x, τ x ∂μ)) * Metric.metricEntropy P μ P.measurable := by
  letI := stripProbability_isProbability μ τ hτ hpos C hC
  have he : F = unitMap P τ hτ hpos := by
    funext z
    apply Subtype.ext
    exact (hformula z).trans (unitMap_apply_val P τ hτ hpos z).symm
  subst F
  exact metricEntropy_unitMap μ P hP τ hτ hpos C hC

end Foundations.Entropy.UnitSlab
