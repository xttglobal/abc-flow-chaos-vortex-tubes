/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-! Strict quadratic growth makes a bounded bi-infinite itinerary unique.
This analytic implication contains no ABC derivative-enclosure assumption in
its definitions. Applying it to ABC requires the separately certified secant
inequality. Hyperbolic bundles are a further conclusion, not proved here. -/
set_option autoImplicit false
namespace ABCFlow.ConeUniqueness

private theorem no_bounded_uniform_growth (f : ℕ → ℝ) (B δ : ℝ)
    (hδ : 0 < δ) (hb : ∀ n, f n ≤ B)
    (hs : ∀ n, f n + δ ≤ f (n + 1)) : False := by
  have hg (n : ℕ) : f 0 + n * δ ≤ f n := by
    induction n with
    | zero => simp
    | succ n ih =>
      have h := hs n
      push_cast
      nlinarith
  obtain ⟨n, hn⟩ := exists_nat_gt ((B - f 0) / δ)
  have hn' := (div_lt_iff₀ hδ).mp hn
  linarith [hg n, hb n]

/-- A bounded bi-infinite scalar sequence cannot grow by a fixed positive
multiple of its absolute value unless it is identically zero. -/
theorem bounded_quadratic_zero (q : ℤ → ℝ) (B ε : ℝ) (hε : 0 < ε)
    (hb : ∀ n, |q n| ≤ B)
    (hs : ∀ n, ε * |q n| ≤ q (n + 1) - q n) : ∀ n, q n = 0 := by
  have hm : Monotone q := monotone_int_of_le_succ fun n => by
    have h := hs n
    have hp := mul_nonneg hε.le (abs_nonneg (q n))
    linarith
  intro k
  apply le_antisymm
  · by_contra h
    have hk : 0 < q k := lt_of_not_ge h
    apply no_bounded_uniform_growth (fun n => q (k + n)) B (ε * q k)
      (mul_pos hε hk)
    · intro n
      exact (le_abs_self _).trans (hb _)
    · intro n
      have hmon : q k ≤ q (k + n) := hm (by omega)
      have habs := le_abs_self (q (k + n))
      have hstep := hs (k + n)
      have heq : k + ((n + 1 : ℕ) : ℤ) = k + n + 1 := by omega
      change q (k + n) + ε * q k ≤ q (k + ((n + 1 : ℕ) : ℤ))
      rw [heq]
      nlinarith
  · by_contra h
    have hk : q k < 0 := lt_of_not_ge h
    apply no_bounded_uniform_growth (fun n => -q (k - n)) B (ε * (-q k))
      (mul_pos hε (neg_pos.mpr hk))
    · intro n
      exact (neg_le_abs _).trans (hb _)
    · intro n
      have hmon : q (k - ((n + 1 : ℕ) : ℤ)) ≤ q k := hm (by omega)
      have habs := neg_le_abs (q (k - ((n + 1 : ℕ) : ℤ)))
      have hstep := hs (k - ((n + 1 : ℕ) : ℤ))
      have heq : k - ((n + 1 : ℕ) : ℤ) + 1 = k - n := by omega
      rw [heq] at hstep
      change -q (k - n) + ε * (-q k) ≤ -q (k - ((n + 1 : ℕ) : ℤ))
      nlinarith

abbrev Plane := Fin 2 → ℝ

def quadratic (v : Plane) : ℝ := v 0 ^ 2 - v 1 ^ 2

def energy (v : Plane) : ℝ := v 0 ^ 2 + v 1 ^ 2

theorem abs_quadratic_le_energy (v : Plane) : |quadratic v| ≤ energy v := by
  rw [abs_le]
  constructor <;> dsimp [quadratic, energy] <;>
    nlinarith [sq_nonneg (v 0), sq_nonneg (v 1)]

/-- Actual vector equality, not merely equality of quadratic values. -/
theorem bounded_cone_orbit_zero (v : ℤ → Plane) (B ε : ℝ) (hε : 0 < ε)
    (hb : ∀ n, |quadratic (v n)| ≤ B)
    (hs : ∀ n, ε * energy (v n) ≤ quadratic (v (n + 1)) - quadratic (v n)) :
    ∀ n, v n = 0 := by
  have hz := bounded_quadratic_zero (fun n => quadratic (v n)) B ε hε hb
    (fun n => (mul_le_mul_of_nonneg_left (abs_quadratic_le_energy (v n)) hε.le).trans (hs n))
  intro n
  have hstep := hs n
  rw [hz n, hz (n + 1), sub_self] at hstep
  have he : energy (v n) ≤ 0 := by nlinarith
  have h0 : v n 0 = 0 := by
    dsimp [energy] at he
    nlinarith [sq_nonneg (v n 0), sq_nonneg (v n 1)]
  have h1 : v n 1 = 0 := by
    dsimp [energy] at he
    nlinarith [sq_nonneg (v n 0), sq_nonneg (v n 1)]
  ext i
  fin_cases i <;> assumption

/-- A uniform secant cone inequality on the square yields injectivity of
bi-infinite coding. The derivative-to-secant and actual ABC inputs remain
separate obligations. -/
theorem square_itinerary_unique (x y : ℤ → Plane) (ε : ℝ) (hε : 0 < ε)
    (hx : ∀ n i, |x n i| ≤ 1) (hy : ∀ n i, |y n i| ≤ 1)
    (hs : ∀ n, ε * energy (x n - y n) ≤
      quadratic (x (n + 1) - y (n + 1)) - quadratic (x n - y n)) : x = y := by
  have hb (n : ℤ) : |quadratic (x n - y n)| ≤ 8 := by
    have hd (i : Fin 2) : |x n i - y n i| ≤ 2 := by
      calc
        _ ≤ |x n i| + |y n i| := abs_sub _ _
        _ ≤ 2 := by linarith [hx n i, hy n i]
    have h0 := (abs_le.mp (hd 0))
    have h1 := (abs_le.mp (hd 1))
    have he := abs_quadratic_le_energy (x n - y n)
    dsimp [energy] at he
    nlinarith [sq_nonneg (x n 0 - y n 0), sq_nonneg (x n 1 - y n 1)]
  have hz := bounded_cone_orbit_zero (fun n => x n - y n) 8 ε hε hb hs
  funext n
  exact sub_eq_zero.mp (hz n)

end ABCFlow.ConeUniqueness
