/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CubicHomologicalAlgebra

/-! Exact complex field algebra for the reality constraint. Analytic area
preservation is not an assumption hidden in the coefficient definitions:
the two exact coefficient constraints are explicit premises. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm

theorem unit_reciprocal_star_sum (u : ℂ) (hu : u*star u=1) (hn : u-1 ≠ 0) :
    1/(u-1)+star (1/(u-1)) = -1 := by
  have hs : star u-1 ≠ 0 := by
    simpa only [star_sub,star_one] using (star_ne_zero.mpr hn)
  simp only [star_div₀,star_one,star_sub]
  field_simp
  linear_combination hu

theorem area_quadratic_elimination (z A B : ℂ) (hu : z*star z=1)
    (h : 2*star z*A+z*star B=0) : B = -2*z^2*star A := by
  have hc := congrArg star h
  simp only [star_add,star_mul,star_ofNat,star_star,star_zero] at hc
  linear_combination z*hc-B*hu

private theorem gap_nonzero (z : ℂ) (hu : z*star z=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) : z-1 ≠ 0 ∧ z^3-1 ≠ 0 := by
  constructor
  · intro h
    apply hd 1
    change 1-z=0
    linear_combination -h
  · intro h
    apply hd 4
    change z^2-star z=0
    linear_combination star z*h-z^2*hu

theorem correction_reduction (z A B C : ℂ) (hu : z*star z=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) (hB : B = -2*z^2*star A) :
    star z*(2*A*(B/(1-z))+B*(A/(z^2-z))+B*star (B/(1-z))+
      2*C*star (C/((star z)^2-z))) =
      4*(Complex.normSq A : ℂ)+6*(Complex.normSq A : ℂ)*(1/(z-1))+
        2*(Complex.normSq C : ℂ)*(1/(z^3-1)) := by
  obtain ⟨hn,hn3⟩ := gap_nonzero z hu hd
  have hs0 : star z ≠ 0 := by intro h; simp [h] at hu
  let t : ℂ := 1/(z-1)
  let s : ℂ := 1/(z^3-1)
  have ht : (z-1)*t=1 := mul_one_div_cancel hn
  have hp : A/(z^2-z)=A*star z*t := by
    apply (div_eq_iff (hd 0)).2
    calc
      A = A*(z*star z)*((z-1)*t) := by rw [hu,ht]; ring
      _ = A*star z*t*(z^2-z) := by ring
  have hq : B/(1-z)=2*z^2*star A*t := by
    apply (div_eq_iff (show 1-z ≠ 0 from hd 1)).2
    rw [hB]
    linear_combination 2*z^2*star A*ht
  have hphase : 1-star z=star z*(z-1) := by linear_combination -hu
  have hqs : star (B/(1-z)) = -2*star z*A*t := by
    simp only [star_div₀,star_sub,star_one]
    apply (div_eq_iff (show 1-star z ≠ 0 from hd 3)).2
    rw [hB]
    simp only [star_neg,star_mul,star_pow,star_ofNat,star_star]
    rw [hphase]
    calc
      _ = (-2*(star z)^2*A)*((z-1)*t) := by rw [ht]; ring
      _ = -2*star z*A*t*(star z*(z-1)) := by ring
  have hphase3 : z^2-star z=star z*(z^3-1) := by linear_combination -z^2*hu
  have hC : star z*C*star (C/((star z)^2-z))=(Complex.normSq C : ℂ)*s := by
    simp only [star_div₀,star_sub,star_pow,star_star]
    rw [hphase3]
    calc
      star z*C*(star C/(star z*(z^3-1))) = C*star C/(z^3-1) := by
        field_simp
      _ = (Complex.normSq C : ℂ)*s := by
        rw [show C*star C=(Complex.normSq C : ℂ) from Complex.mul_conj C]
        simp only [s,div_eq_mul_inv,one_mul]
  have hA : A*star A=(Complex.normSq A : ℂ) := Complex.mul_conj A
  have hfirst : star z*(2*A*(2*z^2*star A*t))=4*z*(Complex.normSq A : ℂ)*t := by
    calc
      _ = 4*z*(z*star z)*(A*star A)*t := by ring
      _ = _ := by rw [hu,hA]; ring
  have hrest : star z*((-2*z^2*star A)*(A*star z*t)+
      (-2*z^2*star A)*(-2*star z*A*t))=2*(Complex.normSq A : ℂ)*t := by
    calc
      _ = 2*(z*star z)^2*(A*star A)*t := by ring
      _ = _ := by rw [hu,hA]; ring
  calc
    _ = star z*(2*A*(B/(1-z)))+star z*(B*(A/(z^2-z))+B*star (B/(1-z)))+
        2*(star z*C*star (C/((star z)^2-z))) := by ring
    _ = 4*z*(Complex.normSq A : ℂ)*t+2*(Complex.normSq A : ℂ)*t+
        2*(Complex.normSq C : ℂ)*s := by rw [hC,hp,hqs,hq,hB,hfirst,hrest]; ring
    _ = _ := by change _=4*(Complex.normSq A : ℂ)+6*(Complex.normSq A : ℂ)*t+2*(Complex.normSq C : ℂ)*s
                linear_combination 4*(Complex.normSq A : ℂ)*ht

theorem resonant_real_part_zero (z A B C D : ℂ) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*A+z*star B=0)
    (hrad : (star z*D).re=Complex.normSq C-Complex.normSq A) :
    (star z*resonantExpression z ![A,B,C,D]).re=0 := by
  have hu := EllipticSpectralGaps.unit_mul_star z hz
  obtain ⟨hn,hn3⟩ := gap_nonzero z hu hd
  have hu3 : z^3*star (z^3)=1 := by
    calc
      _ = (z*star z)^3 := by rw [star_pow]; ring
      _ = 1 := by rw [hu]; norm_num
  have ht := congrArg Complex.re (unit_reciprocal_star_sum z hu hn)
  have hs := congrArg Complex.re (unit_reciprocal_star_sum (z^3) hu3 hn3)
  simp only [Complex.add_re,Complex.star_def,Complex.conj_re,Complex.neg_re,Complex.one_re] at ht hs
  have ht' : (1/(z-1)).re = -1/2 := by linarith
  have hs' : (1/(z^3-1)).re = -1/2 := by linarith
  have he := congrArg Complex.re (correction_reduction z A B C hu hd (area_quadratic_elimination z A B hu hlin))
  have hrhs : (4*(Complex.normSq A : ℂ)+6*(Complex.normSq A : ℂ)*(1/(z-1))+
      2*(Complex.normSq C : ℂ)*(1/(z^3-1))).re=Complex.normSq A-Complex.normSq C := by
    have h4 : (4 : ℂ)*(Complex.normSq A : ℂ)=((4*Complex.normSq A : ℝ) : ℂ) := by push_cast; rfl
    have h6 : (6 : ℂ)*(Complex.normSq A : ℂ)=((6*Complex.normSq A : ℝ) : ℂ) := by push_cast; rfl
    have h2 : (2 : ℂ)*(Complex.normSq C : ℂ)=((2*Complex.normSq C : ℝ) : ℂ) := by push_cast; rfl
    rw [h4,h6,h2]
    simp only [Complex.add_re,Complex.re_ofReal_mul,Complex.ofReal_re,ht',hs']
    ring
  rw [hrhs] at he
  have hres : resonantExpression z ![A,B,C,D] =
      D+(2*A*(B/(1-z))+B*(A/(z^2-z))+B*star (B/(1-z))+2*C*star (C/((star z)^2-z))) := by
    have h := corrected_resonant_eq_expression z ![A,B,C] ![0,D,0,0]
    change D+2*A*(B/(1-z))+B*(A/(z^2-z))+B*star (B/(1-z))+
      2*C*star (C/((star z)^2-z))=resonantExpression z ![A,B,C,D] at h
    linear_combination -h
  rw [hres,mul_add,Complex.add_re,hrad]
  linarith

theorem resonant_eq_imaginary_twist (z : ℂ) (C : Fin 4 → ℂ) (hz : ‖z‖=1)
    (hr : (star z*resonantExpression z C).re=0) :
    resonantExpression z C=Complex.I*z*(twistExpression z C : ℂ) := by
  have hu := EllipticSpectralGaps.unit_mul_star z hz
  have hi : star z*resonantExpression z C=Complex.I*(twistExpression z C : ℂ) := by
    apply Complex.ext
    · rw [hr]
      simp
    · change _=(Complex.I*((star z*resonantExpression z C).im : ℂ)).im
      simp
  calc
    _ = z*(star z*resonantExpression z C) := by rw [← mul_assoc,hu,one_mul]
    _ = _ := by rw [hi]; ring

end ABCFlow.NormalForm

