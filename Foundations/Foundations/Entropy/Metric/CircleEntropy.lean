/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleColumnAlgebra

/-! Full metric entropy of the actual measurable circle rotation skew product.
The upper bound ranges over every finite measurable observable. -/
noncomputable section
open MeasureTheory
open scoped ENNReal
namespace Foundations.Entropy.RotationSkewProduct
variable {X : Type*} [MeasurableSpace X]
variable (δ : ℝ) [Fact (0 < δ)]
local instance : IsProbabilityMeasure (circleProbability δ) := circleProbability_isProbability δ

/-- Arbitrary measurable circle rotations add zero metric entropy to an
invertible probability-preserving base. No ergodicity, generating partition,
finite entropy, or supplied approximation premise is needed. -/
theorem metricEntropy_circle (μ : Measure X) [IsProbabilityMeasure μ]
    (P : X ≃ᵐ X) (hP : MeasurePreserving P μ μ)
    (a : X → AddCircle δ) (ha : Measurable a) :
    Metric.metricEntropy (equiv P a ha) (μ.prod (circleProbability δ)) (equiv P a ha).measurable =
      Metric.metricEntropy P μ P.measurable := by
  let ν := μ.prod (circleProbability δ)
  let R := equiv P a ha
  have hR : MeasurePreserving R ν ν := circle_preserving μ δ P hP a ha
  apply le_antisymm
  · apply Metric.metricEntropy_le
    intro q ω hω
    by_cases hfinite : Metric.metricEntropy P μ P.measurable = ∞
    · simp only [hfinite,le_top]
    let H := (Metric.metricEntropy P μ P.measurable).toReal
    have hreal : Metric.partitionEntropyRate R ν ω R.measurable hω ≤ H := by
      by_contra hnot
      let ε := (Metric.partitionEntropyRate R ν ω R.measurable hω-H)/2
      have hε : 0 < ε := half_pos (sub_pos.mpr (lt_of_not_ge hnot))
      obtain ⟨ζ,hζ,hCζ,herr⟩ := Metric.exists_algebra_observable_conditional_lt ν
        (CircleGrid.columnAlgebra δ) (CircleGrid.columnAlgebra_isSetRing δ)
        (CircleGrid.columnAlgebra_univ δ) (CircleGrid.generateFrom_columnAlgebra δ)
        q ω hω ε hε
      obtain ⟨m,hm,ξ,hξ,f,hdecode⟩ := CircleGrid.observable_factors_rectangle δ q ζ hCζ
      have hr := CircleGrid.rectangle_rate_le_base_entropy δ μ P hP a ha ξ hξ m hm
      have hrr := ENNReal.toReal_mono hfinite hr
      rw [ENNReal.toReal_ofReal (Metric.partitionEntropyRate_nonneg R ν
        (CircleGrid.rectangle δ ξ m hm) R.measurable (CircleGrid.measurable_rectangle δ ξ hξ m hm))] at hrr
      have hz := Metric.partitionEntropyRate_relabel_le R ν hR
        (CircleGrid.rectangle δ ξ m hm) (CircleGrid.measurable_rectangle δ ξ hξ m hm) f
      have hz' : Metric.partitionEntropyRate R ν ζ R.measurable hζ ≤
          Metric.partitionEntropyRate R ν (CircleGrid.rectangle δ ξ m hm) R.measurable
            (CircleGrid.measurable_rectangle δ ξ hξ m hm) := by
        simpa only [hdecode] using hz
      have hc := Metric.partitionEntropyRate_le_add_conditional R ν hR ω ζ hω hζ
      change Metric.partitionEntropyRate R ν (CircleGrid.rectangle δ ξ m hm) R.measurable
        (CircleGrid.measurable_rectangle δ ξ hξ m hm) ≤ H at hrr
      dsimp only [ε] at herr
      linarith
    exact (ENNReal.ofReal_le_ofReal hreal).trans_eq (ENNReal.ofReal_toReal hfinite)
  · exact base_entropy_le μ (circleProbability δ) P a ha

end Foundations.Entropy.RotationSkewProduct
