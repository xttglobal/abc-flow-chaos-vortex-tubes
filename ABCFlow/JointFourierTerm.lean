/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierParameterBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Normed.Operator.Prod

/-! Actual joint Frechet derivative of each quotient Fourier summand and
its summable polynomial-exponential majorant. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def modeDerivative (k : ℤ) (z : ℂ) : ℂ := (Complex.I*(k : ℂ))*mode k z

theorem mode_hasDerivAt (k : ℤ) (z : ℂ) : HasDerivAt (mode k) (modeDerivative k z) z := by
  change HasDerivAt (fun w : ℂ => Complex.exp (Complex.I*(k : ℂ)*w)) (modeDerivative k z) z
  have hh := (Complex.hasDerivAt_exp (Complex.I*(k : ℂ)*z)).comp z
    ((hasDerivAt_id z).const_mul (Complex.I*(k : ℂ)))
  simpa only [modeDerivative,mode,Function.comp_def,mul_one,mul_comm] using hh

theorem modeDerivative_norm (k : ℤ) (z : ℂ) :
    ‖modeDerivative k z‖=(k.natAbs : ℝ)*‖mode k z‖ := by
  simp [modeDerivative,norm_mul,Complex.norm_intCast,Nat.cast_natAbs,Int.cast_abs]

def jointTerm (a : ℤ → ℂ → ℂ) (ω : ℝ) (k : ℤ) (p : ℂ × ℂ) : ℂ :=
  quotient (fun j => a j p.2) ω k*mode k p.1

def jointTermDerivative (a : ℤ → ℂ → ℂ) (ω : ℝ) (k : ℤ) (p : ℂ × ℂ) :
    (ℂ × ℂ) →L[ℂ] ℂ :=
  quotient (fun j => a j p.2) ω k •
    (modeDerivative k p.1 • ContinuousLinearMap.fst ℂ ℂ ℂ) +
  mode k p.1 • (quotient (fun j => deriv (a j) p.2) ω k •
    ContinuousLinearMap.snd ℂ ℂ ℂ)

theorem jointTerm_hasFDerivAt {a : ℤ → ℂ → ℂ} {ω : ℝ} {k : ℤ} {p : ℂ × ℂ}
    (ha : DifferentiableAt ℂ (a k) p.2) :
    HasFDerivAt (jointTerm a ω k) (jointTermDerivative a ω k p) p := by
  exact (((ha.hasDerivAt.div_const (divisor ω k)).comp_hasFDerivAt p hasFDerivAt_snd).mul
    ((mode_hasDerivAt k p.1).comp_hasFDerivAt p hasFDerivAt_fst))

theorem jointTermDerivative_norm_le (a : ℤ → ℂ → ℂ) (ω : ℝ) (k : ℤ) (p : ℂ × ℂ) :
    ‖jointTermDerivative a ω k p‖≤
      (k.natAbs : ℝ)*‖quotient (fun j => a j p.2) ω k*mode k p.1‖ +
      ‖quotient (fun j => deriv (a j) p.2) ω k*mode k p.1‖ := by
  unfold jointTermDerivative
  apply (norm_add_le _ _).trans
  simp only [norm_smul]
  have hf := ContinuousLinearMap.norm_fst_le ℂ ℂ ℂ
  have hs := ContinuousLinearMap.norm_snd_le ℂ ℂ ℂ
  calc
    _ ≤ ‖quotient (fun j => a j p.2) ω k‖*‖modeDerivative k p.1‖ +
        ‖mode k p.1‖*‖quotient (fun j => deriv (a j) p.2) ω k‖ :=
      add_le_add
        (mul_le_mul_of_nonneg_left (by simpa using mul_le_mul_of_nonneg_left hf (norm_nonneg (modeDerivative k p.1))) (norm_nonneg _))
        (mul_le_mul_of_nonneg_left (by simpa using mul_le_mul_of_nonneg_left hs (norm_nonneg (quotient (fun j => deriv (a j) p.2) ω k))) (norm_nonneg _))
    _ = _ := by rw [modeDerivative_norm]; simp only [norm_mul]; ring

theorem polynomial_exponential_integer_summable (n : ℕ) {δ : ℝ} (hδ : 0<δ) :
    Summable (fun k : ℤ => (k.natAbs : ℝ)^n*Real.exp (-δ*(k.natAbs : ℝ))) := by
  have hn := Real.summable_pow_mul_exp_neg_nat_mul n hδ
  apply Summable.of_nat_of_neg_add_one
  · simpa only [Int.natAbs_natCast] using hn
  · have ht := (summable_nat_add_iff 1).mpr hn
    have habs (j : ℕ) : (-( (j : ℤ)+1)).natAbs=j+1 := by
      rw [Int.natAbs_neg,← Int.natCast_add_one,Int.natAbs_natCast]
    simpa only [habs] using ht

end ABCFlow.Cohomological

