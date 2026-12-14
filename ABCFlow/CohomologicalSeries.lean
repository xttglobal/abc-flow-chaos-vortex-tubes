/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! An explicit Fourier coefficient solution of the rotation difference equation.
This algebraic layer requires actual summability; later bounds discharge it. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def mode (k : ℤ) (z : ℂ) : ℂ := Complex.exp (Complex.I*(k : ℂ)*z)
def divisor (ω : ℝ) (k : ℤ) : ℂ := mode k (ω : ℂ)-1
def quotient (a : ℤ → ℂ) (ω : ℝ) (k : ℤ) : ℂ := a k/divisor ω k
def series (a : ℤ → ℂ) (z : ℂ) : ℂ := ∑' k : ℤ, a k*mode k z
def solution (a : ℤ → ℂ) (ω : ℝ) (z : ℂ) : ℂ := series (quotient a ω) z

theorem mode_add (k : ℤ) (z w : ℂ) : mode k (z+w)=mode k z*mode k w := by
  simp only [mode,mul_add,Complex.exp_add]

@[simp] theorem mode_zero_index (z : ℂ) : mode 0 z=1 := by simp [mode]
@[simp] theorem quotient_zero (a : ℤ → ℂ) (ω : ℝ) : quotient a ω 0=0 := by
  simp [quotient,divisor]

theorem quotient_term_difference {a : ℤ → ℂ} {ω : ℝ}
    (ha : a 0=0) (hd : ∀ k : ℤ, k≠0 → divisor ω k≠0) (k : ℤ) (z : ℂ) :
    quotient a ω k*mode k (z+(ω : ℂ))-quotient a ω k*mode k z=a k*mode k z := by
  by_cases hk : k=0
  · simp [hk,ha]
  · rw [mode_add]
    calc
      _ = (quotient a ω k*divisor ω k)*mode k z := by unfold divisor; ring
      _ = a k*mode k z := by rw [quotient,div_mul_cancel₀ _ (hd k hk)]

theorem solution_difference_of_summable {a : ℤ → ℂ} {ω : ℝ} {z : ℂ}
    (ha : a 0=0) (hd : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (hs : Summable (fun k : ℤ => quotient a ω k*mode k z))
    (ht : Summable (fun k : ℤ => quotient a ω k*mode k (z+(ω : ℂ)))) :
    solution a ω (z+(ω : ℂ))-solution a ω z=series a z := by
  unfold solution series
  rw [← ht.tsum_sub hs]
  exact tsum_congr (fun k => quotient_term_difference ha hd k z)

theorem input_summable_of_quotient {a : ℤ → ℂ} {ω : ℝ} {z : ℂ}
    (ha : a 0=0) (hd : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (hs : Summable (fun k : ℤ => quotient a ω k*mode k z))
    (ht : Summable (fun k : ℤ => quotient a ω k*mode k (z+(ω : ℂ)))) :
    Summable (fun k : ℤ => a k*mode k z) := by
  exact (ht.sub hs).congr (fun k => quotient_term_difference ha hd k z)

theorem mode_norm (k : ℤ) (z : ℂ) : ‖mode k z‖=Real.exp (-(k : ℝ)*z.im) := by
  simp [mode,Complex.norm_exp,Complex.mul_re,Complex.mul_im]

theorem mode_norm_le {σ : ℝ} {z : ℂ} (hz : |z.im|≤σ) (k : ℤ) :
    ‖mode k z‖≤Real.exp ((k.natAbs : ℝ)*σ) := by
  rw [mode_norm]
  apply Real.exp_le_exp.mpr
  have hk : (k.natAbs : ℝ)=|(k : ℝ)| := by simp [Nat.cast_natAbs,Int.cast_abs]
  rw [hk]
  calc
    -(k : ℝ)*z.im = -((k : ℝ)*z.im) := by ring
    _ ≤ |(k : ℝ)*z.im| := neg_le_abs _
    _ = |(k : ℝ)| * |z.im| := abs_mul _ _
    _ ≤ |(k : ℝ)| * σ := mul_le_mul_of_nonneg_left hz (abs_nonneg _)

end ABCFlow.Cohomological

