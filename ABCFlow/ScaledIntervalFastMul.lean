/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledInterval

/-! Exact sign dispatch, with the original product for unordered inputs.

The public identity is unconditional. No coefficient ordering certificate,
scale change, rounding, or interval enlargement is introduced. Operation counts
are not a measured performance claim.
-/
set_option autoImplicit false

namespace ABCFlow.ScaledIntervalFastMul

private theorem corners (a b c d l u : ℤ)
    (hla : l ≤ a) (hlb : l ≤ b) (hlc : l ≤ c) (hld : l ≤ d)
    (hau : a ≤ u) (hbu : b ≤ u) (hcu : c ≤ u) (hdu : d ≤ u)
    (hl : l = a ∨ l = b ∨ l = c ∨ l = d)
    (hu : u = a ∨ u = b ∨ u = c ∨ u = d) :
    ScaledInterval.mk l u =
      ⟨min (min a b) (min c d), max (max a b) (max c d)⟩ := by
  have hlo : l = min (min a b) (min c d) := by
    apply le_antisymm (le_min (le_min hla hlb) (le_min hlc hld))
    rcases hl with h | h | h | h <;> subst l <;> simp only [min_le_iff] <;> simp
  have hhi : u = max (max a b) (max c d) := by
    apply le_antisymm _ (max_le (max_le hau hbu) (max_le hcu hdu))
    rcases hu with h | h | h | h <;> subst u <;> simp only [le_max_iff] <;> simp
  rw [hlo, hhi]

def orderedMul (I J : ScaledInterval) : ScaledInterval :=
  if 0 ≤ I.lo then
    if 0 ≤ J.lo then ⟨I.lo * J.lo, I.hi * J.hi⟩
    else if J.hi ≤ 0 then ⟨I.hi * J.lo, I.lo * J.hi⟩
    else ⟨I.hi * J.lo, I.hi * J.hi⟩
  else if I.hi ≤ 0 then
    if 0 ≤ J.lo then ⟨I.lo * J.hi, I.hi * J.lo⟩
    else if J.hi ≤ 0 then ⟨I.hi * J.hi, I.lo * J.lo⟩
    else ⟨I.lo * J.hi, I.lo * J.lo⟩
  else
    if 0 ≤ J.lo then ⟨I.lo * J.hi, I.hi * J.hi⟩
    else if J.hi ≤ 0 then ⟨I.hi * J.lo, I.lo * J.lo⟩
    else ⟨min (I.lo * J.hi) (I.hi * J.lo),
      max (I.lo * J.lo) (I.hi * J.hi)⟩

theorem orderedMul_eq (I J : ScaledInterval)
    (hI : I.lo ≤ I.hi) (hJ : J.lo ≤ J.hi) :
    orderedMul I J = I.mul J := by
  rcases I with ⟨a, b⟩
  rcases J with ⟨c, d⟩
  dsimp at hI hJ
  unfold orderedMul ScaledInterval.mul
  dsimp only
  split_ifs
  all_goals first
    | have hrowA := mul_le_mul_of_nonneg_left hJ (show 0 ≤ a by omega)
    | have hrowA := mul_le_mul_of_nonpos_left hJ (show a ≤ 0 by omega)
  all_goals first
    | have hrowB := mul_le_mul_of_nonneg_left hJ (show 0 ≤ b by omega)
    | have hrowB := mul_le_mul_of_nonpos_left hJ (show b ≤ 0 by omega)
  all_goals first
    | have hcolC := mul_le_mul_of_nonneg_right hI (show 0 ≤ c by omega)
    | have hcolC := mul_le_mul_of_nonpos_right hI (show c ≤ 0 by omega)
  all_goals first
    | have hcolD := mul_le_mul_of_nonneg_right hI (show 0 ≤ d by omega)
    | have hcolD := mul_le_mul_of_nonpos_right hI (show d ≤ 0 by omega)
  all_goals first
    | (apply corners <;> (first | (solve | simp) | omega))
    | have h₁ : a * d ≤ a * c := by omega
      have h₂ : b * c ≤ b * d := by omega
      simp only [min_eq_right h₁, min_eq_left h₂,
        max_eq_left h₁, max_eq_right h₂]

/-- Preserve even unordered input semantics using the original operation. -/
def mul (I J : ScaledInterval) : ScaledInterval :=
  if I.lo ≤ I.hi ∧ J.lo ≤ J.hi then orderedMul I J else I.mul J

theorem mul_eq (I J : ScaledInterval) : mul I J = I.mul J := by
  unfold mul
  split_ifs with h
  · exact orderedMul_eq I J h.1 h.2
  · rfl

end ABCFlow.ScaledIntervalFastMul
