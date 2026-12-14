/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.TwoSided
import Foundations.Entropy.Markov.Tail
import Foundations.Entropy.Markov.ReverseProduct

/-! Centered cylinder masses for the glued two-sided chain.

The backward product is converted by finite stationary balance, without
cancelling transition entries. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The part of a centered word ending at coordinate zero. -/
def leftWord (m r : ℕ) (w : Fin (m+r+1) → I) : Fin (m+1) → I :=
  fun k => w ⟨k.val, by omega⟩
/-- The part of a centered word starting at coordinate zero. -/
def rightWord (m r : ℕ) (w : Fin (m+r+1) → I) : Fin (r+1) → I :=
  fun k => w ⟨m+k.val, by omega⟩
/-- The left part, read from the center toward the past. -/
def backwardWord (m r : ℕ) (w : Fin (m+r+1) → I) : Fin (m+1) → I :=
  leftWord m r w ∘ Fin.rev

theorem center_agrees (m r : ℕ) (w : Fin (m+r+1) → I) :
    backwardWord m r w 0 = rightWord m r w 0 := by
  simp only [backwardWord, Function.comp_apply, Fin.rev_zero, leftWord, rightWord]
  rfl

theorem glue_neg (x : (ℕ → I) × (ℕ → I)) (k : ℕ) (hk : 0 < k) :
    glue x (-(k : ℤ)) = x.2 k := by
  cases k with
  | zero => omega
  | succ k => rfl

/-- The centered cylinder pulls back to one forward prefix and one backward tail. -/
theorem glue_preimage_centered (m r : ℕ) (w : Fin (m+r+1) → I) :
    glue ⁻¹' cyl (-(m : ℤ)) (m+r) w =
      prefixSet r (rightWord m r w) ×ˢ tailSet m (Fin.tail (backwardWord m r w)) := by
  ext x
  change (∀ k : Fin (m+r+1), glue x (-(m : ℤ) + (k.val : ℤ)) = w k) ↔
    (∀ k : Fin (r+1), x.1 k.val = rightWord m r w k) ∧
      (∀ k : Fin m, x.2 (k.val+1) = Fin.tail (backwardWord m r w) k)
  constructor
  · intro h
    constructor
    · intro k
      have hh := h ⟨m+k.val, by omega⟩
      have hz : -(m : ℤ) + ((m+k.val : ℕ) : ℤ) = (k.val : ℤ) := by omega
      simpa only [hz, glue_nat, rightWord] using hh
    · intro k
      have hh := h ⟨m-(k.val+1), by omega⟩
      have hz : -(m : ℤ) + ((m-(k.val+1) : ℕ) : ℤ) = -((k.val+1 : ℕ) : ℤ) := by omega
      rw [hz, glue_neg x _ (by omega)] at hh
      convert hh using 1
      apply congrArg w
      apply Fin.ext
      simp [Fin.tail, backwardWord, leftWord, Fin.rev]
  · rintro ⟨hf, hb⟩ k
    by_cases hk : k.val < m
    · have hh := hb ⟨m-1-k.val, by omega⟩
      have hv : m-1-k.val+1 = m-k.val := by omega
      have hz : -(m : ℤ) + (k.val : ℤ) = -((m-k.val : ℕ) : ℤ) := by omega
      rw [hz, glue_neg x _ (by omega)]
      rw [hv] at hh
      convert hh using 1
      apply congrArg w
      apply Fin.ext
      simp [Fin.tail, backwardWord, leftWord, Fin.rev]
      omega
    · have hh := hf ⟨k.val-m, by omega⟩
      have hz : -(m : ℤ) + (k.val : ℤ) = ((k.val-m : ℕ) : ℤ) := by omega
      rw [hz, glue_nat]
      convert hh using 1
      apply congrArg w
      apply Fin.ext
      simp [rightWord]
      omega

namespace Data
variable (D : Data I)

/-- Splitting at the central vertex separates the left block and the forward edges. -/
theorem blockWeight_split (m r : ℕ) (w : Fin (m+r+1) → I) :
    blockWeight D (m+r) w = blockWeight D m (leftWord m r w) *
      ∏ k : Fin r, D.P (rightWord m r w k.castSucc) (rightWord m r w k.succ) := by
  unfold blockWeight
  rw [Fin.prod_univ_add]
  simp only [leftWord, rightWord]
  rw [mul_assoc]
  congr 2

/-- The actual central-state gluing gives the centered stationary cylinder formula. -/
theorem pathLaw_centered_cyl (m r : ℕ) (w : Fin (m+r+1) → I) :
    D.pathLaw (cyl (-(m : ℤ)) (m+r) w) = ENNReal.ofReal (blockWeight D (m+r) w) := by
  unfold pathLaw
  rw [Measure.finsetSum_apply]
  simp only [Measure.smul_apply, smul_eq_mul]
  have hc (i : I) : D.centerLaw i (cyl (-(m : ℤ)) (m+r) w) =
      (if rightWord m r w 0 = i then 1 else 0) *
        (∏ k : Fin r, ENNReal.ofReal (D.P (rightWord m r w k.castSucc)
          (rightWord m r w k.succ))) *
        (∏ k : Fin m, ENNReal.ofReal (D.reversed.P
          (Fin.cons i (Fin.tail (backwardWord m r w)) k.castSucc)
          (Fin.cons i (Fin.tail (backwardWord m r w)) k.succ))) := by
    unfold centerLaw
    rw [Measure.map_apply measurable_glue (measurableSet_cyl _ _ _),
      glue_preimage_centered, Measure.prod_prod, forward_prefix, forward_tail]
  simp_rw [hc]
  rw [Finset.sum_eq_single (rightWord m r w 0)]
  · simp only [ite_true, one_mul]
    rw [← center_agrees m r w, Fin.cons_self_tail]
    have hr : (∏ k : Fin r, ENNReal.ofReal (D.P (rightWord m r w k.castSucc)
          (rightWord m r w k.succ))) = ENNReal.ofReal
        (∏ k : Fin r, D.P (rightWord m r w k.castSucc) (rightWord m r w k.succ)) := by
      exact (ENNReal.ofReal_prod_of_nonneg (fun k _ => D.hP _ _)).symm
    have hb : (∏ k : Fin m, ENNReal.ofReal (D.reversed.P
          (backwardWord m r w k.castSucc) (backwardWord m r w k.succ))) =
        ENNReal.ofReal (∏ k : Fin m, D.reversed.P
          (backwardWord m r w k.castSucc) (backwardWord m r w k.succ)) := by
      exact (ENNReal.ofReal_prod_of_nonneg (fun k _ => D.reversed.hP _ _)).symm
    rw [hr, hb, ← mul_assoc, ← ENNReal.ofReal_mul (D.hpi _).le,
      ← ENNReal.ofReal_mul (mul_nonneg (D.hpi _).le
        (Finset.prod_nonneg (fun k _ => D.hP _ _)))]
    congr 1
    rw [mul_right_comm]
    change blockWeight D.reversed m (leftWord m r w ∘ Fin.rev) * _ = _
    rw [D.blockWeight_reverse, D.blockWeight_split]
  · intro i _ hi
    simp [Ne.symm hi]
  · simp

end Data
end Foundations.Entropy.Markov
