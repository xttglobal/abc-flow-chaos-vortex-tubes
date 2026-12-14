/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Int.LeastGreatest
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic

/-! A bounded perturbation of positive linear drift crosses zero between
two consecutive integer levels. No convergence or selector regularity is used. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

theorem exists_integer_roof_threshold {h a B : ℝ} (hh : 0 < h)
    (g : ℤ → ℝ) (hg : ∀ n, |g n| ≤ B) :
    ∃ n : ℤ, 0 ≤ h*(a+(n : ℝ))-g n ∧
      h*(a+((n-1 : ℤ) : ℝ))-g (n-1) < 0 := by
  let P : ℤ → Prop := fun n => 0 ≤ h*(a+(n : ℝ))-g n
  have hnonempty : ∃ n : ℤ, P n := by
    obtain ⟨n,hn⟩ := exists_int_gt (B/h-a)
    have hquot : B/h < a+(n : ℝ) := by linarith
    have hprod := (div_lt_iff₀ hh).mp hquot
    exact ⟨n,by dsimp [P]; nlinarith [(abs_le.mp (hg n)).2]⟩
  have hbounded : ∃ b : ℤ, ∀ n : ℤ, P n → b ≤ n := by
    obtain ⟨b,hb⟩ := exists_int_lt ((-B)/h-a)
    have hquot : a+(b : ℝ) < (-B)/h := by linarith
    have hprod := (lt_div_iff₀ hh).mp hquot
    refine ⟨b,?_⟩
    intro n hn
    change 0 ≤ h*(a+(n : ℝ))-g n at hn
    have hbn : (b : ℝ) < (n : ℝ) := by
      nlinarith [(abs_le.mp (hg n)).1]
    exact_mod_cast hbn.le
  obtain ⟨n,hn,hmin⟩ := Int.exists_least_of_bdd hbounded hnonempty
  refine ⟨n,hn,?_⟩
  by_contra hneg
  have hp : P (n-1) := le_of_not_gt hneg
  have := hmin (n-1) hp
  omega

end ABCFlow

