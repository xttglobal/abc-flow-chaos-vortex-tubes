/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalAffineCertificates

/-! Shared-scale affine arithmetic. All finite model coefficients may be
integers; multiplication compares at the squared scale, avoiding rational
normalization at every coefficient of every finite gate. -/
set_option autoImplicit false
noncomputable section
open scoped BigOperators
namespace ABCFlow.RationalAffineArithmetic
variable {n : ℕ}

def scale (d : ℚ) (a : Model n) : Model n :=
  ⟨d*a.center, fun i => d*a.coeff i, |d| * a.error⟩

theorem scale_eval (d : ℚ) (a : Model n) (u : Fin n → ℝ) :
    (scale d a).eval u = (d : ℝ)*a.eval u := by
  simp [scale, Model.eval, linear, Finset.mul_sum, mul_assoc, mul_add]

theorem scale_mem (d : ℚ) {a : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hx : a.Mem u x) : (scale d a).Mem u ((d : ℝ)*x) := by
  change |(d : ℝ)*x-(scale d a).eval u| ≤ _
  rw [scale_eval, ← mul_sub, abs_mul]
  simpa [scale] using mul_le_mul_of_nonneg_left hx (abs_nonneg (d : ℝ))

theorem unscale_mem {d : ℚ} (hd : 0 < d) {a : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hx : (scale d a).Mem u ((d : ℝ)*x)) : a.Mem u x := by
  change |(d : ℝ)*x-(scale d a).eval u| ≤ _ at hx
  rw [scale_eval, ← mul_sub, abs_mul] at hx
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  simp only [scale, Rat.cast_mul, Rat.cast_abs, abs_of_pos hd'] at hx
  change |x-a.eval u| ≤ _
  nlinarith

theorem scaled_mul_mem {d : ℚ} (hd : 0 < d) {a b c : Model n}
    {u : Fin n → ℝ} {x y : ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : a.Mem u ((d : ℝ)*x)) (hy : b.Mem u ((d : ℝ)*y))
    (hgate : (mul a b).error + distance (mul a b) (scale d c) ≤ (scale d c).error) :
    c.Mem u ((d : ℝ)*(x*y)) := by
  apply unscale_mem hd
  have h := round_mem hu (mul_mem hu hx hy) hgate
  have he : (d : ℝ)*((d : ℝ)*(x*y))=((d : ℝ)*x)*((d : ℝ)*y) := by ring
  rw [he]
  exact h

theorem product_residual {x y z k d r : ℝ} (hxy : x*y=k) (hd : 0 < d)
    (hx : d ≤ |x|) (hr : |x*z-k| ≤ d*r) : |y-z| ≤ r := by
  have he : |x| * |y-z| = |x*z-k| := by
    rw [← abs_mul, mul_sub, hxy, abs_sub_comm]
  have h := (mul_le_mul_of_nonneg_right hx (abs_nonneg (y-z))).trans (he.le.trans hr)
  nlinarith

def scaledInverseResidual (d : ℚ) (a b : Model n) : Model n :=
  add (mul a b.exactPart) (constant (-(d*d)))

theorem scaled_inverse_mem {d : ℚ} (hd : 0 < d) {a b : Model n}
    {u : Fin n → ℝ} {x : ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : a.Mem u ((d : ℝ)*x)) {l : ℚ} (hl : 0 < l)
    (hlo : l ≤ a.center-a.radius)
    (hgate : (scaledInverseResidual d a b).magnitude ≤ l*b.error) :
    b.Mem u ((d : ℝ)*x⁻¹) := by
  have hm := interval_mem hu hx
  have hl' : (0 : ℝ) < l := by exact_mod_cast hl
  have hlo' : (l : ℝ) ≤ (d : ℝ)*x :=
    (show (l : ℝ) ≤ ((a.center-a.radius : ℚ) : ℝ) by exact_mod_cast hlo).trans hm.1
  have hx0 : x ≠ 0 := by intro h; rw [h,mul_zero] at hlo'; linarith
  have hr : (scaledInverseResidual d a b).Mem u ((d : ℝ)*x*b.eval u-(d : ℝ)*d) := by
    simpa only [scaledInverseResidual, Rat.cast_neg, Rat.cast_mul, sub_eq_add_neg] using
      add_mem (mul_mem hu hx (exactPart_mem b u)) (constant_mem (-(d*d)) u)
  have hg : ((scaledInverseResidual d a b).magnitude : ℝ) ≤ (l : ℝ)*b.error := by
    exact_mod_cast hgate
  apply product_residual (x := (d : ℝ)*x) (k := (d : ℝ)*d)
    (by field_simp [hx0] <;> ring) hl' (hlo'.trans (le_abs_self _))
    ((abs_le_magnitude hu hr).trans hg)

def scaledSquareResidual (d : ℚ) (a b : Model n) : Model n :=
  add (mul b.exactPart b.exactPart) (neg (scale d a))

theorem scaled_square_mem {d : ℚ} (hd : 0 < d) {a b : Model n}
    {u : Fin n → ℝ} {x y : ℝ} (hu : ∀ i, |u i| ≤ 1)
    (hx : a.Mem u ((d : ℝ)*x)) (hy : y*y=x) (hy0 : 0 ≤ y)
    {l : ℚ} (hl : 0 < l) (hlo : l ≤ b.center-weight b.coeff)
    (hgate : (scaledSquareResidual d a b).magnitude ≤ l*b.error) :
    b.Mem u ((d : ℝ)*y) := by
  have hz := interval_mem hu (exactPart_mem b u)
  have hlo' : (l : ℝ) ≤ b.eval u := by
    apply (show (l : ℝ) ≤ ((b.center-weight b.coeff : ℚ) : ℝ) by exact_mod_cast hlo).trans
    simpa [Model.interval,Model.exactPart,Model.radius] using hz.1
  have hl' : (0 : ℝ) < l := by exact_mod_cast hl
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hr : (scaledSquareResidual d a b).Mem u (b.eval u*b.eval u-(d : ℝ)*((d : ℝ)*x)) := by
    simpa only [scaledSquareResidual,sub_eq_add_neg] using
      add_mem (mul_mem hu (exactPart_mem b u) (exactPart_mem b u)) (neg_mem (scale_mem d hx))
  have hg : ((scaledSquareResidual d a b).magnitude : ℝ) ≤ (l : ℝ)*b.error := by
    exact_mod_cast hgate
  apply square_residual (x := (d : ℝ)*((d : ℝ)*x))
    (by rw [← hy]; ring) hl' _ ((abs_le_magnitude hu hr).trans hg)
  exact (show (l : ℝ) ≤ (d : ℝ)*y+b.eval u by nlinarith).trans (le_abs_self _)

end ABCFlow.RationalAffineArithmetic
