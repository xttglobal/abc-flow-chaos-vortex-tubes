/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalAffineArithmetic

/-! Small rational residual gates for certified reciprocal and positive
square-root operations on the same shared noise vector. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.RationalAffineArithmetic
variable {n : ℕ}

def Model.exactPart (a : Model n) : Model n := ⟨a.center,a.coeff,0⟩
def Model.magnitude (a : Model n) : ℚ := |a.center|+a.radius
def inverseResidual (a b : Model n) : Model n :=
  add (mul a b.exactPart) (constant (-1))
def squareResidual (a b : Model n) : Model n :=
  add (mul b.exactPart b.exactPart) (neg a)

theorem exactPart_mem (a : Model n) (u : Fin n → ℝ) :
    a.exactPart.Mem u (a.eval u) := by
  simp [Model.Mem, Model.exactPart, Model.eval]

theorem abs_le_magnitude {a : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x) :
    |x| ≤ (a.magnitude : ℝ) := by
  have h := mem_deviation hu hx
  have ht := abs_add_le (x-(a.center : ℝ)) (a.center : ℝ)
  have he : x-(a.center : ℝ)+a.center=x := by ring
  rw [he] at ht
  simp only [Model.magnitude, Rat.cast_add, Rat.cast_abs]
  linarith

theorem inverse_mem {a b : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x) {d : ℚ}
    (hd : 0 < d) (hlo : d ≤ a.center-a.radius)
    (hgate : (inverseResidual a b).magnitude ≤ d*b.error) :
    b.Mem u x⁻¹ := by
  have hm := interval_mem hu hx
  have hl : (d : ℝ) ≤ x := by
    have hc : (d : ℝ) ≤ ((a.center-a.radius : ℚ) : ℝ) := by exact_mod_cast hlo
    exact hc.trans hm.1
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hx0 : x ≠ 0 := (hd'.trans_le hl).ne'
  have hr : (inverseResidual a b).Mem u (x*b.eval u-1) := by
    simpa only [inverseResidual, Rat.cast_neg, Rat.cast_one, sub_eq_add_neg] using
      add_mem (mul_mem hu hx (exactPart_mem b u)) (constant_mem (-1) u)
  have hr' := abs_le_magnitude hu hr
  have hg : ((inverseResidual a b).magnitude : ℝ) ≤ (d : ℝ)*b.error := by
    exact_mod_cast hgate
  exact inverse_residual (mul_inv_cancel₀ hx0) hd'
    (hl.trans (le_abs_self x)) (hr'.trans hg)

theorem square_mem {a b : Model n} {u : Fin n → ℝ} {x y : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x) (hy : y*y=x) (hy0 : 0 ≤ y)
    {d : ℚ} (hd : 0 < d) (hlo : d ≤ b.center-weight b.coeff)
    (hgate : (squareResidual a b).magnitude ≤ d*b.error) :
    b.Mem u y := by
  have hz := interval_mem hu (exactPart_mem b u)
  have hl : (d : ℝ) ≤ b.eval u := by
    have hc : (d : ℝ) ≤ ((b.center-weight b.coeff : ℚ) : ℝ) := by exact_mod_cast hlo
    apply hc.trans
    simpa [Model.interval, Model.exactPart, Model.radius] using hz.1
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hr : (squareResidual a b).Mem u (b.eval u*b.eval u-x) := by
    simpa only [squareResidual, sub_eq_add_neg] using
      add_mem (mul_mem hu (exactPart_mem b u) (exactPart_mem b u)) (neg_mem hx)
  have hr' := abs_le_magnitude hu hr
  have hg : ((squareResidual a b).magnitude : ℝ) ≤ (d : ℝ)*b.error := by
    exact_mod_cast hgate
  apply square_residual hy hd' _ (hr'.trans hg)
  exact (show (d : ℝ) ≤ y+b.eval u by linarith).trans (le_abs_self _)

end ABCFlow.RationalAffineArithmetic
