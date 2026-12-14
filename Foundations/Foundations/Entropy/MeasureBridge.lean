/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.FiniteEntropy

/-! Normalized singleton sums and their finite-law identification.

Total mass divides singleton masses before entropy is taken. The
conditional-measure integral interface is not treated here. -/
noncomputable section
open scoped BigOperators Classical
open Finset MeasureTheory
namespace Foundations.Entropy
open FiniteLaw
variable {α : Type*} [MeasurableSpace α]

/-- Singleton-sum entropy after division by total mass, including the zero measure. -/
def measureEntropy (μ : Measure α) : ℝ :=
  ∑' a, Real.negMulLog ((((μ Set.univ)⁻¹ • μ) {a}).toReal)

@[simp] theorem measureEntropy_zero : measureEntropy (0 : Measure α) = 0 := by
  simp [measureEntropy]

/-- The entropy of a measure product with a zero factor is zero. -/
theorem measureEntropy_zero_prod {β : Type*} [MeasurableSpace β] (μ : Measure β) :
    measureEntropy ((0 : Measure α).prod μ) = 0 := by
  rw [Measure.zero_prod, measureEntropy_zero]

theorem measureEntropy_eq_sum (μ : Measure α) (A : Finset α)
    (hA : μ (A : Set α)ᶜ = 0) :
    measureEntropy μ = ∑ a ∈ A, Real.negMulLog ((((μ Set.univ)⁻¹ • μ) {a}).toReal) := by
  apply tsum_eq_sum
  intro a ha
  have hz : μ {a} = 0 := le_antisymm (hA ▸ measure_mono (by simpa using ha)) zero_le
  simp [Measure.smul_apply, hz]

theorem normalized_singleton_mass (μ : Measure α) (a : α) :
    (((μ Set.univ)⁻¹ • μ) {a}).toReal = (μ {a}).toReal / (μ Set.univ).toReal := by
  simp [Measure.smul_apply, ENNReal.toReal_mul, ENNReal.toReal_inv, div_eq_mul_inv, mul_comm]

/-- At total mass one the normalized expression is the original singleton sum. -/
theorem measureEntropy_of_mass_one (μ : Measure α) (hμ : μ Set.univ = 1)
    (A : Finset α) (hA : μ (A : Set α)ᶜ = 0) :
    measureEntropy μ = ∑ a ∈ A, Real.negMulLog ((μ {a}).toReal) := by
  rw [measureEntropy_eq_sum μ A hA]
  simp [hμ]

end Foundations.Entropy

namespace Foundations.Entropy
open FiniteLaw MeasureTheory
variable {α : Type*}

/-- The support-sum law entropy equals normalized finite-measure entropy exactly. -/
theorem entropy_eq_measureEntropy (p : FiniteLaw α) :
    entropy p = @measureEntropy α ⊤ p.toMeasure := by
  letI : MeasurableSpace α := ⊤
  have hA : p.toMeasure (p.support : Set α)ᶜ = 0 := by
    change p.toPMF.toMeasure (p.support : Set α)ᶜ = 0
    apply (p.toPMF.toMeasure_apply_eq_zero_iff trivial).mpr
    rw [Set.disjoint_left]
    intro a ha hnot
    exact hnot (by simpa [support] using ha)
  rw [measureEntropy_of_mass_one _ p.toMeasure_univ p.support hA]
  simp [entropy, mass]

end Foundations.Entropy
