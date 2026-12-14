/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ComplexRealTaylor

/-! Actual degree-two and degree-three real Taylor homogeneous terms expressed
in the complex coordinate and its conjugate. All coefficients are defined from
the same germ's actual derivatives, with the factorial normalization proved. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.ComplexRealTaylor
open LocalJet

def quadraticCoefficients (f : ℂ → ℂ) (x : ℂ) : Fin 3 → ℂ :=
  let a := second f x 1 1; let b := second f x 1 Complex.I
  let c := second f x Complex.I Complex.I
  ![(a-2*Complex.I*b-c)/8,(a+c)/4,(a+2*Complex.I*b-c)/8]
def cubicCoefficients (f : ℂ → ℂ) (x : ℂ) : Fin 4 → ℂ :=
  let a := third f x 1 1 1; let b := third f x 1 1 Complex.I
  let c := third f x 1 Complex.I Complex.I; let d := third f x Complex.I Complex.I Complex.I
  ![(a-3*Complex.I*b-3*c+Complex.I*d)/48,
    (a-Complex.I*b+c-Complex.I*d)/16,
    (a+Complex.I*b+c+Complex.I*d)/16,
    (a+3*Complex.I*b-3*c-Complex.I*d)/48]

private theorem quadratic_algebra (a b c w : ℂ) :
    ((w.re : ℂ)^2*a+2*(w.re : ℂ)*(w.im : ℂ)*b+(w.im : ℂ)^2*c)/2 =
    (a-2*Complex.I*b-c)/8*w^2 + (a+c)/4*w*star w +
      (a+2*Complex.I*b-c)/8*(star w)^2 := by
  apply Complex.ext <;>
    norm_num [Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
      Complex.normSq_apply,Complex.star_def,pow_succ] <;> ring

private theorem cubic_algebra (a b c d w : ℂ) :
    ((w.re : ℂ)^3*a+3*(w.re : ℂ)^2*(w.im : ℂ)*b+
      3*(w.re : ℂ)*(w.im : ℂ)^2*c+(w.im : ℂ)^3*d)/6 =
    (a-3*Complex.I*b-3*c+Complex.I*d)/48*w^3 +
    (a-Complex.I*b+c-Complex.I*d)/16*w^2*star w +
    (a+Complex.I*b+c+Complex.I*d)/16*w*(star w)^2 +
    (a+3*Complex.I*b-3*c-Complex.I*d)/48*(star w)^3 := by
  apply Complex.ext <;>
    norm_num [Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
      Complex.normSq_apply,Complex.star_def,pow_succ] <;> ring

theorem quadratic_term {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (w : ℂ) :
    term f x 2 w = quadraticCoefficients f x 0*w^2 +
      quadraticCoefficients f x 1*w*star w + quadraticCoefficients f x 2*(star w)^2 := by
  rw [term_two,second_diagonal ha]
  exact quadratic_algebra (second f x 1 1) (second f x 1 Complex.I)
    (second f x Complex.I Complex.I) w

theorem cubic_term {f : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ f x) (w : ℂ) :
    term f x 3 w = cubicCoefficients f x 0*w^3 + cubicCoefficients f x 1*w^2*star w +
      cubicCoefficients f x 2*w*(star w)^2 + cubicCoefficients f x 3*(star w)^3 := by
  rw [term_three,third_diagonal ha]
  exact cubic_algebra (third f x 1 1 1) (third f x 1 1 Complex.I)
    (third f x 1 Complex.I Complex.I) (third f x Complex.I Complex.I Complex.I) w

theorem quadratic_series {f : ℂ → ℂ} {x : ℂ} {p : FormalMultilinearSeries ℝ ℂ ℂ}
    (hp : HasFPowerSeriesAt f p x) (w : ℂ) :
    p 2 (fun _ => w) = quadraticCoefficients f x 0*w^2 +
      quadraticCoefficients f x 1*w*star w + quadraticCoefficients f x 2*(star w)^2 := by
  rw [← term_eq_series hp]
  exact quadratic_term hp.analyticAt w

theorem cubic_series {f : ℂ → ℂ} {x : ℂ} {p : FormalMultilinearSeries ℝ ℂ ℂ}
    (hp : HasFPowerSeriesAt f p x) (w : ℂ) :
    p 3 (fun _ => w) = cubicCoefficients f x 0*w^3 + cubicCoefficients f x 1*w^2*star w +
      cubicCoefficients f x 2*w*(star w)^2 + cubicCoefficients f x 3*(star w)^3 := by
  rw [← term_eq_series hp]
  exact cubic_term hp.analyticAt w

end ABCFlow.ComplexRealTaylor

