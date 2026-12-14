/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticSpectralGaps
import ABCFlow.RationalInterval

/-! Finite rational trace gates give quantitative squared spectral gaps.
Positive lower bounds are separate from qualitative ellipticity. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.EllipticSpectralGaps

def gapIntervals (B : RationalInterval) : Fin 4 → RationalInterval :=
  ![(RationalInterval.point 2).add B.neg,
    (RationalInterval.point 4).add (B.pow 2).neg,
    ((RationalInterval.point 2).add ((RationalInterval.point 3).mul B)).add (B.pow 3).neg,
    ((RationalInterval.point 4).mul (B.pow 2)).add (B.pow 4).neg]

theorem gapIntervals_mem {B : RationalInterval} {t : ℝ} (ht : t ∈ B) (n : Fin 4) :
    gapPolynomial t n ∈ gapIntervals B n := by
  fin_cases n
  · simpa [gapIntervals, gapPolynomial, sub_eq_add_neg] using
      RationalInterval.add_mem (RationalInterval.mem_point 2) (RationalInterval.neg_mem ht)
  · simpa [gapIntervals, gapPolynomial, sub_eq_add_neg] using
      RationalInterval.add_mem (RationalInterval.mem_point 4)
        (RationalInterval.neg_mem (RationalInterval.pow_mem ht 2))
  · simpa [gapIntervals, gapPolynomial, sub_eq_add_neg] using
      RationalInterval.add_mem
        (RationalInterval.add_mem (RationalInterval.mem_point 2)
          (RationalInterval.mul_mem (RationalInterval.mem_point 3) ht))
        (RationalInterval.neg_mem (RationalInterval.pow_mem ht 3))
  · simpa [gapIntervals, gapPolynomial, sub_eq_add_neg] using
      RationalInterval.add_mem
        (RationalInterval.mul_mem (RationalInterval.mem_point 4) (RationalInterval.pow_mem ht 2))
        (RationalInterval.neg_mem (RationalInterval.pow_mem ht 4))

def Valid (B : RationalInterval) (r : Fin 4 → ℚ) : Prop :=
  -2 < B.lo ∧ B.hi < 2 ∧ ∀ n, 0 < r n ∧ r n ≤ (gapIntervals B n).lo

instance (B : RationalInterval) (r : Fin 4 → ℚ) : Decidable (Valid B r) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ ∀ _, _ ∧ _))

theorem Valid.matrix_gap_lower {B : RationalInterval} {r : Fin 4 → ℚ}
    (h : Valid B r) (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det = 1) (ht : M.trace ∈ B)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) (n : Fin 4) :
    (r n : ℝ) ≤ ‖1-z^(n.val+1)‖^2 := by
  have hlo : (-2 : ℝ) < (B.lo : ℝ) := by exact_mod_cast h.1
  have hhi : (B.hi : ℝ) < 2 := by exact_mod_cast h.2.1
  rw [matrix_gap_sq M hd (hlo.trans_le ht.1) (ht.2.trans_lt hhi) z hz n]
  exact (Rat.cast_le.mpr (h.2.2 n).2).trans (gapIntervals_mem ht n).1

theorem Valid.matrix_gap_ne_zero {B : RationalInterval} {r : Fin 4 → ℚ}
    (h : Valid B r) (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det = 1) (ht : M.trace ∈ B)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) (n : Fin 4) :
    1-z^(n.val+1) ≠ 0 := by
  have hr : (0 : ℝ) < (r n : ℝ) := Rat.cast_pos.mpr (h.2.2 n).1
  have hg := h.matrix_gap_lower M hd ht z hz n
  intro he
  rw [he, norm_zero, zero_pow (by decide : (2 : ℕ) ≠ 0)] at hg
  linarith

end ABCFlow.EllipticSpectralGaps

