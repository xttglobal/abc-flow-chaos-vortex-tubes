/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.WindowEvents

/-! Uniform symmetric-difference control of actual event correlations;
Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical BigOperators Topology ENNReal symmDiff
open MeasureTheory Set Finset Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

theorem pathLaw_real_preimage_iterate (D : Data I) (k : ℕ) (A : Set (ℤ → I))
    (hA : MeasurableSet A) : D.pathLaw.real ((shift^[k]) ⁻¹' A) = D.pathLaw.real A := by
  unfold Measure.real
  rw [(D.shift_measurePreserving.iterate k).measure_preimage hA.nullMeasurableSet]

/-- The error is independent of the separation time. -/
theorem eventCorrelation_symmDiff_bound (D : Data I) (A B C E : Set (ℤ → I))
    (hA : MeasurableSet A) (hB : MeasurableSet B)
    (hC : MeasurableSet C) (hE : MeasurableSet E) (k : ℕ) :
    |eventCorrelation D A B k - eventCorrelation D C E k| ≤
      D.pathLaw.real (A ∆ C) + D.pathLaw.real (B ∆ E) := by
  have hk := measurable_shift (I := I) |>.iterate k
  have hi : (A ∩ (shift^[k]) ⁻¹' B) ∆ (C ∩ (shift^[k]) ⁻¹' E) ⊆
      (A ∆ C) ∪ (shift^[k]) ⁻¹' (B ∆ E) := by
    intro x hx
    simp only [Set.mem_symmDiff, Set.mem_inter_iff, Set.mem_preimage, Set.mem_union] at *
    tauto
  calc
    _ ≤ D.pathLaw.real ((A ∩ (shift^[k]) ⁻¹' B) ∆ (C ∩ (shift^[k]) ⁻¹' E)) :=
      abs_measureReal_sub_le_measureReal_symmDiff (hA.inter (hB.preimage hk)).nullMeasurableSet
        (hC.inter (hE.preimage hk)).nullMeasurableSet
    _ ≤ D.pathLaw.real ((A ∆ C) ∪ (shift^[k]) ⁻¹' (B ∆ E)) := measureReal_mono hi
    _ ≤ D.pathLaw.real (A ∆ C) + D.pathLaw.real ((shift^[k]) ⁻¹' (B ∆ E)) :=
      measureReal_union_le _ _
    _ = _ := by rw [pathLaw_real_preimage_iterate D k _ (hB.symmDiff hE)]

/-- Products of event masses have the same uniform approximation bound. -/
theorem product_mass_symmDiff_bound (D : Data I) (A B C E : Set (ℤ → I))
    (hA : MeasurableSet A) (hB : MeasurableSet B)
    (hC : MeasurableSet C) (hE : MeasurableSet E) :
    |D.pathLaw.real A * D.pathLaw.real B - D.pathLaw.real C * D.pathLaw.real E| ≤
      D.pathLaw.real (A ∆ C) + D.pathLaw.real (B ∆ E) := by
  have hAC := abs_measureReal_sub_le_measureReal_symmDiff
    (μ := D.pathLaw) hA.nullMeasurableSet hC.nullMeasurableSet
  have hBE := abs_measureReal_sub_le_measureReal_symmDiff
    (μ := D.pathLaw) hB.nullMeasurableSet hE.nullMeasurableSet
  have he : D.pathLaw.real A * D.pathLaw.real B - D.pathLaw.real C * D.pathLaw.real E =
      (D.pathLaw.real A - D.pathLaw.real C) * D.pathLaw.real B +
      D.pathLaw.real C * (D.pathLaw.real B - D.pathLaw.real E) := by ring
  rw [he]
  apply (abs_add_le _ _).trans
  rw [abs_mul, abs_mul, abs_of_nonneg measureReal_nonneg, abs_of_nonneg measureReal_nonneg]
  exact add_le_add ((mul_le_mul_of_nonneg_left measureReal_le_one (abs_nonneg _)).trans
    (by simpa using hAC)) ((mul_le_mul_of_nonneg_right measureReal_le_one (abs_nonneg _)).trans
      (by simpa using hBE))

/-- Averaging preserves the same uniform error bound, including the empty average. -/
theorem correlationAverage_symmDiff_bound (D : Data I) (A B C E : Set (ℤ → I))
    (hA : MeasurableSet A) (hB : MeasurableSet B)
    (hC : MeasurableSet C) (hE : MeasurableSet E) (N : ℕ) :
    |correlationAverage D A B N - correlationAverage D C E N| ≤
      D.pathLaw.real (A ∆ C) + D.pathLaw.real (B ∆ E) := by
  by_cases hN : N = 0
  · subst N
    simp only [correlationAverage, scalarAverage_zero, sub_self, abs_zero]
    positivity
  unfold correlationAverage scalarAverage
  rw [← mul_sub, ← Finset.sum_sub_distrib, abs_mul,
    abs_of_nonneg (inv_nonneg.mpr (Nat.cast_nonneg N))]
  apply (mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) (by positivity)).trans
  apply (mul_le_mul_of_nonneg_left (Finset.sum_le_sum (fun k _ =>
    eventCorrelation_symmDiff_bound D A B C E hA hB hC hE k)) (by positivity)).trans
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  rw [inv_mul_cancel_left₀ (show (N : ℝ) ≠ 0 by exact_mod_cast hN)]

end Foundations.Entropy.Markov.Ergodic
