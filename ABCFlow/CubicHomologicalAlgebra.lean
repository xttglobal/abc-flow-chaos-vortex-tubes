/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalFormCoefficientBounds

/-! Exact finite homological identities for F o H = H o G through degree three.
The anti-linear contribution is retained. These are homogeneous identities,
not actual composition jets or a symplectic nonlinear coordinate change. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm

def quadraticPoly (Q : Fin 3 → ℂ) (w : ℂ) : ℂ :=
  Q 0*w^2+Q 1*w*star w+Q 2*(star w)^2
def cubicPoly (D : Fin 4 → ℂ) (w : ℂ) : ℂ :=
  D 0*w^3+D 1*w^2*star w+D 2*w*(star w)^2+D 3*(star w)^3
def quadraticDirectional (Q : Fin 3 → ℂ) (w v : ℂ) : ℂ :=
  (2*Q 0*w+Q 1*star w)*v+(Q 1*w+2*Q 2*star w)*star v
def quadraticCorrection (z : ℂ) (Q : Fin 3 → ℂ) : Fin 3 → ℂ :=
  ![Q 0/(z^2-z),Q 1/(1-z),Q 2/((star z)^2-z)]
def correctedCubic (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (P : Fin 3 → ℂ) : Fin 4 → ℂ :=
  ![D 0+2*Q 0*P 0+Q 1*star (P 2),
    D 1+2*Q 0*P 1+Q 1*P 0+Q 1*star (P 1)+2*Q 2*star (P 2),
    D 2+2*Q 0*P 2+Q 1*P 1+Q 1*star (P 0)+2*Q 2*star (P 1),
    D 3+Q 1*P 2+2*Q 2*star (P 0)]
def cubicCorrection (z : ℂ) (R : Fin 4 → ℂ) : Fin 4 → ℂ :=
  ![R 0/(z^3-z),0,R 2/(z*(star z)^2-z),R 3/((star z)^3-z)]

theorem quadratic_homological (z : ℂ) (hz : ‖z‖=1) (Q : Fin 3 → ℂ)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) (w : ℂ) :
    z*quadraticPoly (quadraticCorrection z Q) w+quadraticPoly Q w =
      quadraticPoly (quadraticCorrection z Q) (z*w) := by
  have h0 : quadraticCorrection z Q 0*(z^2-z)=Q 0 := div_mul_cancel₀ _ (hd 0)
  have h1 : quadraticCorrection z Q 1*(1-z)=Q 1 := div_mul_cancel₀ _ (hd 1)
  have h2 : quadraticCorrection z Q 2*((star z)^2-z)=Q 2 := div_mul_cancel₀ _ (hd 2)
  have hu := EllipticSpectralGaps.unit_mul_star z hz
  simp only [quadraticPoly,star_mul]
  linear_combination -w^2*h0 - (w*star w)*h1 - (star w)^2*h2 -
    (quadraticCorrection z Q 1*w*star w)*hu

theorem corrected_cubic_identity (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (P : Fin 3 → ℂ) (w : ℂ) :
    cubicPoly D w+quadraticDirectional Q w (quadraticPoly P w) =
      cubicPoly (correctedCubic Q D P) w := by
  change (D 0*w^3+D 1*w^2*star w+D 2*w*(star w)^2+D 3*(star w)^3)+
    ((2*Q 0*w+Q 1*star w)*(P 0*w^2+P 1*w*star w+P 2*(star w)^2)+
      (Q 1*w+2*Q 2*star w)*star (P 0*w^2+P 1*w*star w+P 2*(star w)^2)) =
    (D 0+2*Q 0*P 0+Q 1*star (P 2))*w^3+
    (D 1+2*Q 0*P 1+Q 1*P 0+Q 1*star (P 1)+2*Q 2*star (P 2))*w^2*star w+
    (D 2+2*Q 0*P 2+Q 1*P 1+Q 1*star (P 0)+2*Q 2*star (P 1))*w*(star w)^2+
    (D 3+Q 1*P 2+2*Q 2*star (P 0))*(star w)^3
  simp only [star_add,star_mul,star_pow,star_star]
  ring

theorem cubic_homological (z : ℂ) (R : Fin 4 → ℂ)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) (w : ℂ) :
    z*cubicPoly (cubicCorrection z R) w+cubicPoly R w =
      R 1*w^2*star w+cubicPoly (cubicCorrection z R) (z*w) := by
  have h0 : cubicCorrection z R 0*(z^3-z)=R 0 := div_mul_cancel₀ _ (hd 5)
  have h2 : cubicCorrection z R 2*(z*(star z)^2-z)=R 2 := div_mul_cancel₀ _ (hd 6)
  have h3 : cubicCorrection z R 3*((star z)^3-z)=R 3 := div_mul_cancel₀ _ (hd 7)
  have h1 : cubicCorrection z R 1=0 := rfl
  simp only [cubicPoly,h1,zero_mul,add_zero,star_mul]
  linear_combination -w^3*h0 - (w*(star w)^2)*h2 - (star w)^3*h3

theorem conjugate_quadratic_quotients (z : ℂ) (Q : Fin 3 → ℂ) (d : ℂ) :
    quadraticQuotient z ![Q 0,Q 1,Q 2,d] 3=star (quadraticCorrection z Q 1) ∧
    quadraticQuotient z ![Q 0,Q 1,Q 2,d] 4=star (quadraticCorrection z Q 2) := by
  change star (Q 1)/(1-star z)=star (Q 1/(1-z)) ∧
    star (Q 2)/(z^2-star z)=star (Q 2/((star z)^2-z))
  simp only [star_div₀,star_sub,star_one,star_pow,star_star,and_self]

theorem corrected_resonant_eq_expression (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) :
    correctedCubic Q D (quadraticCorrection z Q) 1 = resonantExpression z ![Q 0,Q 1,Q 2,D 1] := by
  obtain ⟨h3,h4⟩ := conjugate_quadratic_quotients z Q (D 1)
  have h0 : quadraticQuotient z ![Q 0,Q 1,Q 2,D 1] 0=quadraticCorrection z Q 0 := rfl
  have h1 : quadraticQuotient z ![Q 0,Q 1,Q 2,D 1] 1=quadraticCorrection z Q 1 := rfl
  change D 1+2*Q 0*quadraticCorrection z Q 1+Q 1*quadraticCorrection z Q 0+
      Q 1*star (quadraticCorrection z Q 1)+2*Q 2*star (quadraticCorrection z Q 2) =
    D 1+(2 : ℝ) • (Q 0*quadraticQuotient z ![Q 0,Q 1,Q 2,D 1] 1)+
      Q 1*quadraticQuotient z ![Q 0,Q 1,Q 2,D 1] 0+
      Q 1*quadraticQuotient z ![Q 0,Q 1,Q 2,D 1] 3+
      (2 : ℝ) • (Q 2*quadraticQuotient z ![Q 0,Q 1,Q 2,D 1] 4)
  rw [h0,h1,h3,h4]
  simp only [Complex.real_smul,Complex.ofReal_ofNat]
  ring

end ABCFlow.NormalForm

