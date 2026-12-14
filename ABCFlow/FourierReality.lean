/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierActualSolver

/-! Actual coefficient conjugation and reality of the explicit quotient
solution. These algebraic identities do not assert convergence on their own. -/
set_option autoImplicit false
noncomputable section
open scoped ComplexConjugate

namespace ABCFlow.Cohomological

theorem mode_conj (k : ℤ) (z : ℂ) : conj (mode k z)=mode (-k) (conj z) := by
  simp only [mode,← Complex.exp_conj,map_mul,Complex.conj_I,map_intCast,Int.cast_neg]
  congr 1
  ring

theorem fourierInputCoeff_conj {f : ℂ → ℂ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f (x : ℂ))=f (x : ℂ)) (k : ℤ) :
    fourierInputCoeff f (-k)=conj (fourierInputCoeff f k) := by
  unfold fourierInputCoeff
  simp only [Complex.real_smul,map_mul,Complex.conj_ofReal,
    ← intervalIntegral.intervalIntegral_conj,neg_neg]
  congr 1
  apply intervalIntegral.integral_congr
  intro x hx
  simp only [hf x hx,mode_conj,Complex.conj_ofReal,neg_neg]

theorem divisor_conj (ω : ℝ) (k : ℤ) : divisor ω (-k)=conj (divisor ω k) := by
  simp only [divisor,map_sub,map_one,mode_conj,Complex.conj_ofReal]

theorem quotient_conj {a : ℤ → ℂ} (ha : ∀ k, a (-k)=conj (a k)) (ω : ℝ) (k : ℤ) :
    quotient a ω (-k)=conj (quotient a ω k) := by
  simp only [quotient,ha,divisor_conj,map_div₀]

theorem series_conj {a : ℤ → ℂ} (ha : ∀ k, a (-k)=conj (a k)) (z : ℂ) :
    conj (series a z)=series a (conj z) := by
  unfold series
  rw [Complex.conj_tsum]
  calc
    _ = ∑' k : ℤ, a (-k)*mode (-k) (conj z) := by
      apply tsum_congr
      intro k
      rw [map_mul,mode_conj,← ha k]
    _ = _ := (Equiv.neg ℤ).tsum_eq (fun k : ℤ => a k*mode k (conj z))

theorem actual_solution_conj {f : ℂ → ℂ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f (x : ℂ))=f (x : ℂ))
    (ω : ℝ) (z : ℂ) :
    conj (solution (fourierInputCoeff f) ω z)=solution (fourierInputCoeff f) ω (conj z) :=
  series_conj (quotient_conj (fourierInputCoeff_conj hf) ω) z

theorem actual_solution_real {f : ℂ → ℂ}
    (hf : ∀ x∈Set.uIcc 0 (2*Real.pi), conj (f (x : ℂ))=f (x : ℂ))
    (ω x : ℝ) : (solution (fourierInputCoeff f) ω (x : ℂ)).im=0 := by
  apply Complex.conj_eq_iff_im.mp
  simpa only [Complex.conj_ofReal] using actual_solution_conj hf ω (x : ℂ)

end ABCFlow.Cohomological

