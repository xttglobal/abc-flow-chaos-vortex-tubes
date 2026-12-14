/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticMatrix

/-! Algebraic exclusion of resonances through order six.

Only the determinant-one characteristic quadratic and the coarse strict trace
interval (1,2) are needed. No angle, oriented rotation, or trigonometric bound
is asserted. Numerical trace containment is a separate caller obligation.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Polynomial

theorem quadratic_nonresonance_six (t : ℝ) (hl : 1<t) (hu : t<2)
    (z : ℂ) (hq : z^2-(t : ℂ)*z+1=0) (n : ℕ) (hn : 1≤n) (hn' : n≤6) :
    z^n ≠ 1 := by
  have hz0 : z ≠ 0 := by
    intro h
    subst z
    norm_num at hq
  have hz1 : z ≠ 1 := by
    intro h
    rw [h] at hq
    have hr := congrArg Complex.re hq
    simp at hr
    linarith
  have hzm : z ≠ -1 := by
    intro h
    rw [h] at hq
    have hr := congrArg Complex.re hq
    simp at hr
    linarith
  have h1 : z^1 ≠ 1 := by simpa only [pow_one] using hz1
  have h2 : z^2 ≠ 1 := by
    intro h
    have hf : (z-1)*(z+1)=0 := by linear_combination h
    rcases mul_eq_zero.mp hf with h | h
    · exact hz1 (sub_eq_zero.mp h)
    · apply hzm
      linear_combination h
  have h3 : z^3 ≠ 1 := by
    intro h
    have hf : (z-1)*(z^2+z+1)=0 := by linear_combination h
    have hs : z^2+z+1=0 := (mul_eq_zero.mp hf).resolve_left
      (fun h => hz1 (sub_eq_zero.mp h))
    have ht : ((t : ℂ)+1)*z=0 := by linear_combination hs-hq
    have ht' : (t : ℂ)+1=0 := (mul_eq_zero.mp ht).resolve_right hz0
    have hr : t+1=0 := by exact_mod_cast ht'
    linarith
  have h4 : z^4 ≠ 1 := by
    intro h
    have hf : (z^2-1)*(z^2+1)=0 := by linear_combination h
    have hs : z^2+1=0 := (mul_eq_zero.mp hf).resolve_left
      (fun h => h2 (sub_eq_zero.mp h))
    have ht : (t : ℂ)*z=0 := by linear_combination hs-hq
    have ht' : (t : ℂ)=0 := (mul_eq_zero.mp ht).resolve_right hz0
    have hr : t=0 := by exact_mod_cast ht'
    linarith
  have h5 : z^5 ≠ 1 := by
    intro h
    have hf : (z-1)*(z^4+z^3+z^2+z+1)=0 := by linear_combination h
    have hs : z^4+z^3+z^2+z+1=0 := (mul_eq_zero.mp hf).resolve_left
      (fun h => hz1 (sub_eq_zero.mp h))
    have ht : ((t : ℂ)^2+(t : ℂ)-1)*z^2=0 := by
      linear_combination hs-(z^2+((t : ℂ)+1)*z+1)*hq
    have ht' : (t : ℂ)^2+(t : ℂ)-1=0 :=
      (mul_eq_zero.mp ht).resolve_right (pow_ne_zero 2 hz0)
    have hr : t^2+t-1=0 := by exact_mod_cast ht'
    nlinarith [sq_nonneg t]
  have h6 : z^6 ≠ 1 := by
    intro h
    have hf : (z^3-1)*(z^3+1)=0 := by linear_combination h
    have hs : z^3+1=0 := (mul_eq_zero.mp hf).resolve_left
      (fun h => h3 (sub_eq_zero.mp h))
    have hf' : (z+1)*(z^2-z+1)=0 := by linear_combination hs
    have hzplus : z+1 ≠ 0 := by
      intro h
      apply hzm
      linear_combination h
    have hs' : z^2-z+1=0 := (mul_eq_zero.mp hf').resolve_left hzplus
    have ht : ((t : ℂ)-1)*z=0 := by linear_combination hs'-hq
    have ht' : (t : ℂ)-1=0 := (mul_eq_zero.mp ht).resolve_right hz0
    have hr : t-1=0 := by exact_mod_cast ht'
    linarith
  interval_cases n <;> assumption

/-- Every actual complex eigenvalue of the real determinant-one matrix is
nonresonant through order six; no distinguished conjugate is selected. -/
theorem matrix_nonresonance_six (M : Matrix (Fin 2) (Fin 2) ℝ)
    (hd : M.det=1) (hl : 1<M.trace) (hu : M.trace<2)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z)
    (n : ℕ) (hn : 1≤n) (hn' : n≤6) : z^n ≠ 1 := by
  have hdet : (M.map Complex.ofReal).det=1 := by
    change (Complex.ofRealHom.mapMatrix M).det=1
    rw [← Complex.ofRealHom.map_det,hd]
    rfl
  have htrace : (M.map Complex.ofReal).trace=(M.trace : ℂ) :=
    (AddMonoidHom.map_trace Complex.ofRealHom M).symm
  have hr := hz
  rw [Module.End.hasEigenvalue_iff_isRoot_charpoly,
    Matrix.charpoly_toLin',Matrix.charpoly_fin_two,hdet,htrace] at hr
  have hq : z^2-(M.trace : ℂ)*z+1=0 := by
    simpa only [Polynomial.IsRoot,Polynomial.eval_add,Polynomial.eval_sub,
      Polynomial.eval_pow,Polynomial.eval_X,Polynomial.eval_mul,Polynomial.eval_C] using hr
  exact quadratic_nonresonance_six M.trace hl hu z hq n hn hn'

end ABCFlow
