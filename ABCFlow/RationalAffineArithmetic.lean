/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval

/-! Exact affine arithmetic on a shared finite noise vector. The remainder
is scalar, while all first-order coefficients retain their dependencies.
Rational rounding is checked by a separate coefficient-distance gate.
Inverse and square-root candidates use algebraic residuals, not an assumed
analytic approximation or an external numerical evaluator. -/

set_option autoImplicit false
noncomputable section
open scoped BigOperators

namespace ABCFlow.RationalAffineArithmetic

structure Model (n : ℕ) where
  center : ℚ
  coeff : Fin n → ℚ
  error : ℚ

variable {n : ℕ}

def linear (a : Fin n → ℚ) (u : Fin n → ℝ) : ℝ :=
  ∑ i, (a i : ℝ) * u i

def weight (a : Fin n → ℚ) : ℚ := ∑ i, |a i|

def Model.eval (a : Model n) (u : Fin n → ℝ) : ℝ :=
  a.center + linear a.coeff u

def Model.Mem (a : Model n) (u : Fin n → ℝ) (x : ℝ) : Prop :=
  |x - a.eval u| ≤ (a.error : ℝ)

def Model.radius (a : Model n) : ℚ := weight a.coeff + a.error

def Model.interval (a : Model n) : RationalInterval :=
  ⟨a.center - a.radius, a.center + a.radius⟩

def constant (c : ℚ) : Model n := ⟨c, fun _ => 0, 0⟩

def add (a b : Model n) : Model n :=
  ⟨a.center + b.center, fun i => a.coeff i + b.coeff i, a.error + b.error⟩

def neg (a : Model n) : Model n :=
  ⟨-a.center, fun i => -a.coeff i, a.error⟩

def mul (a b : Model n) : Model n :=
  ⟨a.center * b.center,
    fun i => a.center * b.coeff i + b.center * a.coeff i,
    |a.center| * b.error + |b.center| * a.error + a.radius * b.radius⟩

def distance (a b : Model n) : ℚ :=
  |a.center - b.center| + weight (fun i => a.coeff i - b.coeff i)

theorem linear_bound (a : Fin n → ℚ) (u : Fin n → ℝ)
    (hu : ∀ i, |u i| ≤ 1) : |linear a u| ≤ (weight a : ℝ) := by
  calc
    |linear a u| ≤ ∑ i, |(a i : ℝ) * u i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, |(a i : ℝ)| := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul]
      exact (mul_le_mul_of_nonneg_left (hu i) (abs_nonneg _)).trans_eq (mul_one _)
    _ = (weight a : ℝ) := by simp [weight]

theorem mem_deviation {a : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x) :
    |x - (a.center : ℝ)| ≤ (a.radius : ℝ) := by
  calc
    |x - (a.center : ℝ)| = |(x-a.eval u) + linear a.coeff u| := by
      congr 1
      simp only [Model.eval]
      ring
    _ ≤ |x-a.eval u| + |linear a.coeff u| := abs_add_le _ _
    _ ≤ (a.error : ℝ) + (weight a.coeff : ℝ) := add_le_add hx (linear_bound _ u hu)
    _ = (a.radius : ℝ) := by simp [Model.radius, add_comm]

theorem interval_mem {a : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x) : x ∈ a.interval := by
  have h := abs_le.mp (mem_deviation hu hx)
  change (((a.center-a.radius : ℚ) : ℝ) ≤ x) ∧ x ≤ ((a.center+a.radius : ℚ) : ℝ)
  push_cast
  constructor <;> linarith

theorem constant_mem (c : ℚ) (u : Fin n → ℝ) : (constant c).Mem u (c : ℝ) := by
  simp [Model.Mem, Model.eval, constant, linear]

theorem add_mem {a b : Model n} {u : Fin n → ℝ} {x y : ℝ}
    (hx : a.Mem u x) (hy : b.Mem u y) : (add a b).Mem u (x+y) := by
  have he : (add a b).eval u = a.eval u + b.eval u := by
    simp [Model.eval, add, linear, add_mul, Finset.sum_add_distrib]
    ring
  change |x+y-(add a b).eval u| ≤ _
  rw [he]
  have h := add_le_add hx hy
  have ha := abs_add_le (x-a.eval u) (y-b.eval u)
  simp only [add, Rat.cast_add]
  convert ha.trans h using 1 <;> congr 1 <;> ring

theorem neg_mem {a : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hx : a.Mem u x) : (neg a).Mem u (-x) := by
  have he : (neg a).eval u = -a.eval u := by
    simp [Model.eval, neg, linear, Finset.sum_neg_distrib, add_comm]
  change |-x-(neg a).eval u| ≤ _
  rw [he]
  simpa only [Model.Mem, neg, neg_sub_neg, abs_sub_comm] using hx

theorem mul_mem {a b : Model n} {u : Fin n → ℝ} {x y : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x) (hy : b.Mem u y) :
    (mul a b).Mem u (x*y) := by
  have he : (mul a b).eval u = (a.center : ℝ)*b.center +
      (a.center : ℝ)*linear b.coeff u + (b.center : ℝ)*linear a.coeff u := by
    simp [Model.eval, mul, linear, add_mul, Finset.sum_add_distrib,
      Finset.mul_sum, mul_assoc]
    ring
  have hid : x*y-(mul a b).eval u =
      (a.center : ℝ)*(y-b.eval u) + (b.center : ℝ)*(x-a.eval u) +
      (x-a.center)*(y-b.center) := by
    rw [he]
    simp only [Model.eval]
    ring
  have ha := mem_deviation hu hx
  have hb := mem_deviation hu hy
  have hb0 : 0 ≤ (b.radius : ℝ) := (abs_nonneg _).trans hb
  change |x*y-(mul a b).eval u| ≤ _
  rw [hid]
  calc
    _ ≤ |(a.center : ℝ)*(y-b.eval u)| + |(b.center : ℝ)*(x-a.eval u)| +
        |(x-a.center)*(y-b.center)| := by
      have h1 := abs_add_le ((a.center : ℝ)*(y-b.eval u)) ((b.center : ℝ)*(x-a.eval u))
      have h2 := abs_add_le ((a.center : ℝ)*(y-b.eval u) + (b.center : ℝ)*(x-a.eval u))
        ((x-a.center)*(y-b.center))
      linarith
    _ ≤ |(a.center : ℝ)| * b.error + |(b.center : ℝ)| * a.error +
        (a.radius : ℝ)*b.radius := by
      simp only [abs_mul]
      exact add_le_add (add_le_add
        (mul_le_mul_of_nonneg_left hy (abs_nonneg _))
        (mul_le_mul_of_nonneg_left hx (abs_nonneg _)))
        (mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha))
    _ = ((mul a b).error : ℝ) := by simp [mul]

theorem eval_distance (a b : Model n) (u : Fin n → ℝ)
    (hu : ∀ i, |u i| ≤ 1) : |a.eval u-b.eval u| ≤ (distance a b : ℝ) := by
  have he : a.eval u-b.eval u = ((a.center-b.center : ℚ) : ℝ) +
      linear (fun i => a.coeff i-b.coeff i) u := by
    simp [Model.eval, linear, sub_mul, Finset.sum_sub_distrib]
    ring
  rw [he]
  exact (abs_add_le _ _).trans (by
    simpa [distance] using add_le_add_left (linear_bound _ u hu) |((a.center-b.center : ℚ) : ℝ)|)

theorem round_mem {a b : Model n} {u : Fin n → ℝ} {x : ℝ}
    (hu : ∀ i, |u i| ≤ 1) (hx : a.Mem u x)
    (h : a.error + distance a b ≤ b.error) : b.Mem u x := by
  have hr : (a.error : ℝ)+(distance a b : ℝ) ≤ b.error := by exact_mod_cast h
  change |x-b.eval u| ≤ _
  calc
    _ = |(x-a.eval u)+(a.eval u-b.eval u)| := by congr 1; ring
    _ ≤ |x-a.eval u|+|a.eval u-b.eval u| := abs_add_le _ _
    _ ≤ (a.error : ℝ)+(distance a b : ℝ) := add_le_add hx (eval_distance _ _ u hu)
    _ ≤ _ := hr

/-- An approximate reciprocal is certified by a multiplication residual. -/
theorem inverse_residual {x y z d r : ℝ} (hxy : x*y=1) (hd : 0 < d)
    (hx : d ≤ |x|) (hr : |x*z-1| ≤ d*r) : |y-z| ≤ r := by
  have he : |x| * |y-z| = |x*z-1| := by
    rw [← abs_mul, mul_sub, hxy, abs_sub_comm]
  have h := (mul_le_mul_of_nonneg_right hx (abs_nonneg (y-z))).trans (he.le.trans hr)
  nlinarith

/-- A square-root candidate is certified by its square residual and the
separation of the positive root from the negative root. -/
theorem square_residual {x y z d r : ℝ} (hy : y*y=x) (hd : 0 < d)
    (hs : d ≤ |y+z|) (hr : |z*z-x| ≤ d*r) : |y-z| ≤ r := by
  have he : |y+z| * |y-z| = |z*z-x| := by
    rw [← abs_mul, ← hy]
    have he' : (y+z)*(y-z)=y*y-z*z := by ring
    rw [he', abs_sub_comm]
  have h := (mul_le_mul_of_nonneg_right hs (abs_nonneg (y-z))).trans (he.le.trans hr)
  nlinarith

theorem normalized_noise {x c r : ℝ} (hr : 0 < r) (hx : |x-c| ≤ r) :
    |(x-c)/r| ≤ 1 ∧ c+r*((x-c)/r)=x := by
  constructor
  · rw [abs_div, abs_of_pos hr]
    exact (div_le_one hr).mpr hx
  · field_simp
    ring

end ABCFlow.RationalAffineArithmetic

