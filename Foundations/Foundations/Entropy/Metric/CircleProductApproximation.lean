/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleGridBoundary

/-! The actual quantization error in a product probability, uniformly for
an arbitrary measurable circle shift depending on the base point. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.CircleGrid
variable {X J : Type*} [MeasurableSpace X]
variable (δ : ℝ) [Fact (0 < δ)]

def approximateShift (m : ℕ) (hm : 0 < m) (Q : ℕ) (hQ : 0 < Q)
    (c : X → AddCircle δ) (z : X × AddCircle δ) : Fin m :=
  quantize δ m hm (representative δ Q (quantize δ Q hQ z.2) +
    representative δ Q (quantize δ Q hQ (c z.1)))

theorem measurable_approximateShift (m : ℕ) (hm : 0 < m) (Q : ℕ) (hQ : 0 < Q)
    (c : X → AddCircle δ) (hc : Measurable c) :
    Measurable (approximateShift δ m hm Q hQ c) := by
  have hrep : Measurable (representative δ Q) := measurable_of_finite _
  exact (measurable_quantize δ m hm).comp
    ((hrep.comp ((measurable_quantize δ Q hQ).comp measurable_snd)).add
      (hrep.comp ((measurable_quantize δ Q hQ).comp (hc.comp measurable_fst))))

/-- Fubini averages the uniform fiber bound against the original base law. -/
theorem product_disagreement_le (μ : Measure X) [IsProbabilityMeasure μ]
    (m : ℕ) (hm : 0 < m) (Q : ℕ) (hQ : 0 < Q)
    (c : X → AddCircle δ) (hc : Measurable c) :
    ((μ.prod (RotationSkewProduct.circleProbability δ)) {z |
      quantize δ m hm (z.2+c z.1) ≠ approximateShift δ m hm Q hQ c z}).toReal ≤ 4*(m : ℝ)/Q := by
  letI := RotationSkewProduct.circleProbability_isProbability δ
  let ν := RotationSkewProduct.circleProbability δ
  let E : Set (X × AddCircle δ) := {z |
    quantize δ m hm (z.2+c z.1) ≠ approximateShift δ m hm Q hQ c z}
  have hE : MeasurableSet E :=
    (measurableSet_eq_fun ((measurable_quantize δ m hm).comp
      (measurable_snd.add (hc.comp measurable_fst)))
      (measurable_approximateShift δ m hm Q hQ c hc)).compl
  have hf (x : X) : ν (Prod.mk x ⁻¹' E) ≤ ENNReal.ofReal (4*(m : ℝ)/Q) := by
    have h := ENNReal.ofReal_le_ofReal (quantized_sum_disagreement_le δ m hm Q hQ (c x))
    rw [ENNReal.ofReal_toReal (measure_ne_top ν _)] at h
    exact h
  have hmass : (μ.prod ν) E ≤ ENNReal.ofReal (4*(m : ℝ)/Q) := by
    rw [Measure.prod_apply hE]
    exact (lintegral_mono hf).trans_eq (by simp)
  have hreal := ENNReal.toReal_mono ENNReal.ofReal_ne_top hmass
  simpa only [ENNReal.toReal_ofReal (by positivity : 0 ≤ 4*(m : ℝ)/Q)] using hreal

/-- Recording any identical base label on both sides leaves exactly the
same actual disagreement event. -/
theorem product_pair_disagreement_le (μ : Measure X) [IsProbabilityMeasure μ]
    (m : ℕ) (hm : 0 < m) (Q : ℕ) (hQ : 0 < Q)
    (c : X → AddCircle δ) (hc : Measurable c) (ξ : X → J) :
    ((μ.prod (RotationSkewProduct.circleProbability δ)) {z |
      (ξ z.1,quantize δ m hm (z.2+c z.1)) ≠
        (ξ z.1,approximateShift δ m hm Q hQ c z)}).toReal ≤ 4*(m : ℝ)/Q := by
  simpa only [ne_eq,Prod.mk.injEq,true_and] using product_disagreement_le δ μ m hm Q hQ c hc

end Foundations.Entropy.CircleGrid
