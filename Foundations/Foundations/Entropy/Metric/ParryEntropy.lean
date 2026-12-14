/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.SubshiftEntropy

/-! The actual zero-one Parry entropy is the Perron logarithm;
Parry, *Intrinsic Markov chains* (1964), Theorem 5 and p. 62. -/
noncomputable section
open scoped ENNReal
open MeasureTheory Matrix
namespace Foundations.Entropy.Metric
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]
variable (A : Matrix I I ℝ) (hA : ∀ i j, 0 ≤ A i j) (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
  (ρ : ℝ) (hρ : 0 < ρ) (r l : I → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i)
  (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1)
include h01 hA hρ hr hl her hel hpair

/-- The full actual path entropy equals log ρ without a primitive hypothesis. -/
theorem parry_metricEntropy :
    metricEntropy pathShiftEquiv (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).pathLaw
      pathShiftEquiv.measurable = ENNReal.ofReal (Real.log ρ) := by
  rw [markov_metricEntropy, Markov.parryData_edgeEntropy A hA h01 ρ hρ r l hr hl her hel hpair]

/-- Nonnegative actual edge entropy forces the Perron value to be at least one. -/
theorem parry_one_le : 1 ≤ ρ := by
  have h := markov_edgeEntropy_nonneg (Markov.parryData A hA ρ hρ r l hr hl her hel hpair)
  rw [Markov.parryData_edgeEntropy A hA h01 ρ hρ r l hr hl her hel hpair] at h
  exact (Real.log_nonneg_iff hρ).mp h

/-- The same logarithm computes full entropy on every compatible actual SFT subtype. -/
theorem parry_subshift_metricEntropy (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j →
      (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).P i j = 0) :
    letI := (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).subshiftLaw_isProbability E hforbid
    metricEntropy (subshiftEquiv E)
      ((Markov.parryData A hA ρ hρ r l hr hl her hel hpair).subshiftLaw E)
      (subshiftEquiv E).measurable = ENNReal.ofReal (Real.log ρ) := by
  letI := (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).subshiftLaw_isProbability E hforbid
  rw [subshift_metricEntropy _ E hforbid,
    Markov.parryData_edgeEntropy A hA h01 ρ hρ r l hr hl her hel hpair]

/-- For deterministic transitions, including permutation cycles, the actual Perron value is one. -/
theorem parry_one_of_deterministic
    (hP01 : ∀ i j, (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).P i j = 0 ∨
      (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).P i j = 1) : ρ = 1 := by
  let D := Markov.parryData A hA ρ hρ r l hr hl her hel hpair
  have hz : D.edgeEntropy = 0 := by
    rw [D.edgeEntropy_eq_log_sum]
    have h (i j : I) : D.pi i * D.P i j * Real.log (D.P i j) = 0 := by
      rcases hP01 i j with he | he <;> simp [show D.P i j = _ from he]
    simp [h]
  have hl := Markov.parryData_edgeEntropy A hA h01 ρ hρ r l hr hl her hel hpair
  change D.edgeEntropy = Real.log ρ at hl
  exact Real.eq_one_of_pos_of_log_eq_zero hρ (hl.symm.trans hz)

/-- Deterministic Parry cycles have zero actual full metric entropy. -/
theorem parry_metricEntropy_zero_of_deterministic
    (hP01 : ∀ i j, (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).P i j = 0 ∨
      (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).P i j = 1) :
    metricEntropy pathShiftEquiv (Markov.parryData A hA ρ hρ r l hr hl her hel hpair).pathLaw
      pathShiftEquiv.measurable = 0 := by
  rw [parry_metricEntropy A hA h01 ρ hρ r l hr hl her hel hpair,
    parry_one_of_deterministic A hA h01 ρ hρ r l hr hl her hel hpair hP01]
  simp

end Foundations.Entropy.Metric
