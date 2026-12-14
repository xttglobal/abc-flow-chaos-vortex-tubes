/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticMatrix

/-! Exact trace-polynomial squared gaps for unit elliptic multipliers.
The four indices represent powers one through four; no angle branch is selected. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.EllipticSpectralGaps
open Polynomial

def gapPolynomial (t : ℝ) : Fin 4 → ℝ :=
  ![2-t, 4-t^2, 2+3*t-t^3, 4*t^2-t^4]

theorem unit_mul_star (z : ℂ) (hz : ‖z‖ = 1) : z * star z = 1 := by
  change z * (starRingEnd ℂ) z = 1
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hz]
  norm_num

theorem trace_of_quadratic (t : ℝ) (z : ℂ) (hz : ‖z‖ = 1)
    (hq : z^2-(t : ℂ)*z+1=0) : z + star z = (t : ℂ) := by
  have hp := unit_mul_star z hz
  linear_combination star z * hq - (z-(t : ℂ))*hp

theorem gap_sq_from_power_sum (z : ℂ) (hz : ‖z‖ = 1) (n : ℕ) :
    ‖1-z^n‖^2 = 2-(z^n+star (z^n)).re := by
  rw [Complex.sq_norm, Complex.normSq_sub, Complex.normSq_one,
    Complex.normSq_eq_norm_sq, norm_pow, hz]
  simp only [one_pow, one_mul, Complex.star_def, Complex.add_re, Complex.conj_re]
  ring

theorem unit_gap_sq (t : ℝ) (z : ℂ) (hz : ‖z‖ = 1)
    (ht : z+star z=(t : ℂ)) (n : Fin 4) :
    ‖1-z^(n.val+1)‖^2 = gapPolynomial t n := by
  have hp := unit_mul_star z hz
  have h2 : z^2+(star z)^2=((t^2-2 : ℝ) : ℂ) := by
    push_cast
    linear_combination (z+star z+(t : ℂ))*ht - 2*hp
  have h3 : z^3+(star z)^3=((t^3-3*t : ℝ) : ℂ) := by
    push_cast
    linear_combination ((z+star z)^2+(z+star z)*(t : ℂ)+(t : ℂ)^2-3)*ht -
      3*(z+star z)*hp
  have h4 : z^4+(star z)^4=((t^4-4*t^2+2 : ℝ) : ℂ) := by
    push_cast at h2 ⊢
    linear_combination (z^2+(star z)^2+(t : ℂ)^2-2)*h2 - 2*(z*star z+1)*hp
  rw [gap_sq_from_power_sum z hz]
  simp only [star_pow]
  fin_cases n
  · change 2-(z^1+(star z)^1).re = 2-t
    simp only [pow_one, ht, Complex.ofReal_re]
  · change 2-(z^2+(star z)^2).re = 4-t^2
    rw [h2, Complex.ofReal_re]
    ring
  · change 2-(z^3+(star z)^3).re = 2+3*t-t^3
    rw [h3, Complex.ofReal_re]
    ring
  · change 2-(z^4+(star z)^4).re = 4*t^2-t^4
    rw [h4, Complex.ofReal_re]
    ring

theorem eigenvalue_quadratic (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det = 1)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) :
    z^2-(M.trace : ℂ)*z+1=0 := by
  have hdet : (M.map Complex.ofReal).det=1 := by
    change (Complex.ofRealHom.mapMatrix M).det=1
    rw [← Complex.ofRealHom.map_det, hd]
    rfl
  have htrace : (M.map Complex.ofReal).trace=(M.trace : ℂ) :=
    (AddMonoidHom.map_trace Complex.ofRealHom M).symm
  rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
    Matrix.charpoly_fin_two, hdet, htrace] at hz
  simpa only [Polynomial.IsRoot, Polynomial.eval_add, Polynomial.eval_sub,
    Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_mul, Polynomial.eval_C] using hz

/-- Every multiplier, including either conjugate branch, obeys the same gap identities. -/
theorem matrix_gap_sq (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det = 1)
    (hl : -2 < M.trace) (hu : M.trace < 2) (z : ℂ)
    (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) (n : Fin 4) :
    ‖1-z^(n.val+1)‖^2 = gapPolynomial M.trace n := by
  obtain ⟨w, _, hw, _, he⟩ := elliptic_matrix_multipliers M hd hl hu
  have hn : ‖z‖ = 1 := by
    rcases (he z).mp hz with rfl | rfl
    · exact hw
    · simpa only [norm_star] using hw
  exact unit_gap_sq M.trace z hn (trace_of_quadratic M.trace z hn (eigenvalue_quadratic M hd z hz)) n

end ABCFlow.EllipticSpectralGaps

