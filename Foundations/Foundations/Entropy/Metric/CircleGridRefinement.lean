/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleGrid

/-! Exact common refinement of two actual half-open circle grids. -/
noncomputable section
namespace Foundations.Entropy.CircleGrid
variable (δ : ℝ) [Fact (0 < δ)]

/-- The fine label divided by the multiplicity recovers the coarse label,
including grid endpoints and the circle seam. -/
theorem quantize_mul_div (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (u : AddCircle δ) :
    (quantize δ (m*n) (Nat.mul_pos hm hn) u).val / n = (quantize δ m hm u).val := by
  change ⌊((m*n : ℕ) : ℝ) * phase δ u / δ⌋₊ / n = ⌊(m : ℝ) * phase δ u / δ⌋₊
  rw [Nat.cast_mul]
  have he : (m : ℝ)*n*phase δ u/δ = ((m : ℝ)*phase δ u/δ)*n := by ring
  rw [he]
  exact Nat.mul_cast_floor_div_cancel hn.ne' _

def coarseLeft (m n : ℕ) (hn : 0 < n) (j : Fin (m*n)) : Fin m :=
  ⟨j.val/n,(Nat.div_lt_iff_lt_mul hn).mpr j.isLt⟩

def coarseRight (m n : ℕ) (hm : 0 < m) (j : Fin (m*n)) : Fin n :=
  ⟨j.val/m,(Nat.div_lt_iff_lt_mul hm).mpr (by simpa only [Nat.mul_comm] using j.isLt)⟩

theorem coarseLeft_quantize (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (u : AddCircle δ) :
    coarseLeft m n hn (quantize δ (m*n) (Nat.mul_pos hm hn) u) = quantize δ m hm u :=
  Fin.ext (quantize_mul_div δ m n hm hn u)

theorem coarseRight_quantize (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (u : AddCircle δ) :
    coarseRight m n hm (quantize δ (m*n) (Nat.mul_pos hm hn) u) = quantize δ n hn u := by
  apply Fin.ext
  simpa only [coarseRight,quantize,Nat.mul_comm n m] using quantize_mul_div δ n m hn hm u

end Foundations.Entropy.CircleGrid
