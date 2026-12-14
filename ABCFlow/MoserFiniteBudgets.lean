/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityComposition
import Mathlib.Analysis.SpecificLimits.Basic

/-! Finite dyadic sums control the actual accumulated Lipschitz recurrence.
No infinite product or logarithm estimate is required for these finite gates. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser
open NearIdentity

theorem dyadic_decay {a : ℕ → ℝ} (hstep : ∀ n, a (n+1)≤a n/2) (n : ℕ) :
    a n≤a 0*(1/2)^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      _≤a n/2 := hstep n
      _≤(a 0*(1/2)^n)/2 := div_le_div_of_nonneg_right ih (by norm_num)
      _=a 0*(1/2)^(n+1) := by rw [pow_succ]; ring

theorem finite_dyadic_sum {a : ℕ → ℝ} (ha : 0≤a 0)
    (hstep : ∀ n, a (n+1)≤a n/2) (n : ℕ) :
    (∑ i∈Finset.range n, a i)≤2*a 0 := by
  calc
    _≤∑ i∈Finset.range n, a 0*(1/2)^i :=
      Finset.sum_le_sum (fun i _ => dyadic_decay hstep i)
    _=a 0*(∑ i∈Finset.range n, (1/2 : ℝ)^i) := (Finset.mul_sum _ _ _).symm
    _≤a 0*2 := mul_le_mul_of_nonneg_left (sum_geometric_two_le n) ha
    _=2*a 0 := by ring

theorem lip_budget_le_twice_sum {κ : ℕ → ℝ≥0}
    (hsum : ∀ n, (∑ i∈Finset.range n, (κ i : ℝ))≤1/2) (n : ℕ) :
    (lipBudget κ n : ℝ)≤2*(∑ i∈Finset.range n, (κ i : ℝ)) := by
  induction n with
  | zero => simp [lipBudget]
  | succ n ih =>
    have hL : (lipBudget κ n : ℝ)≤1 := by linarith [hsum n]
    simp only [lipBudget,NNReal.coe_add,NNReal.coe_mul,NNReal.coe_one,Finset.sum_range_succ]
    nlinarith [show 0≤(κ n : ℝ) from (κ n).coe_nonneg]

theorem dyadic_lip_budget {κ : ℕ → ℝ≥0}
    (hstep : ∀ n, (κ (n+1) : ℝ)≤(κ n : ℝ)/2) (hzero : (κ 0 : ℝ)≤1/8) (n : ℕ) :
    (lipBudget κ n : ℝ)≤1/2 ∧ lipBudget κ n<1 := by
  have hsum j : (∑ i∈Finset.range j, (κ i : ℝ))≤1/4 := by
    have hh := finite_dyadic_sum (a := fun i => (κ i : ℝ)) (κ 0).coe_nonneg hstep j
    linarith
  have hh := lip_budget_le_twice_sum (fun j => (hsum j).trans (by norm_num)) n
  have hhalf : (lipBudget κ n : ℝ)≤1/2 := by linarith [hsum n]
  exact ⟨hhalf,show (lipBudget κ n : ℝ)<1 by linarith⟩

end ABCFlow.Moser

