/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricSequences
import ABCFlow.MoserFiniteBudgets

/-! The actual geometric correction budgets give uniform finite prefix control. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser.Geometric

def componentSeq (C γ q d : ℝ) (n : ℕ) : ℝ :=
  coefficientBudget C γ (lossSeq q n)*errorSeq d n

variable {C γ q R d : ℝ} (h : Seed C γ q R d)
include h

theorem Seed.component_nonneg (n : ℕ) : 0 ≤ componentSeq C γ q d n :=
  mul_nonneg (h.coefficient_nonneg n) (h.error_seq_nonneg n)

def Seed.lipschitzSeq (n : ℕ) : ℝ≥0 :=
  ⟨5*componentSeq C γ q d n/radiusSeq R n,
    div_nonneg (mul_nonneg (by norm_num) (h.component_nonneg n)) (h.radius_bounds n).1.le⟩

theorem Seed.lipschitz_formula (n : ℕ) :
    (h.lipschitzSeq n : ℝ) =
      5*coefficientBudget C γ (lossSeq q n)*errorSeq d n/radiusSeq R n := by
  change 5*(coefficientBudget C γ (lossSeq q n)*errorSeq d n)/radiusSeq R n = _
  ring

omit h in
theorem component_seq_step (C γ q d : ℝ) (n : ℕ) :
    componentSeq C γ q d (n+1) = componentSeq C γ q d n/131072 := by
  simp only [componentSeq, coefficient_seq_succ, error_seq_step, errorRatio]
  ring

theorem Seed.lipschitz_step (n : ℕ) :
    (h.lipschitzSeq (n+1) : ℝ) = (h.lipschitzSeq n : ℝ)/2 := by
  rw [h.lipschitz_formula, h.lipschitz_formula,
    coefficient_seq_succ, radius_seq_step, error_seq_step]
  dsimp [radiusRatio, errorRatio]
  field_simp [(h.radius_bounds n).1.ne']
  <;> ring

theorem Seed.budget_decay (n : ℕ) :
    componentSeq C γ q d (n+1) ≤ componentSeq C γ q d n/2 ∧
      (h.lipschitzSeq (n+1) : ℝ) ≤ (h.lipschitzSeq n : ℝ)/2 := by
  rw [component_seq_step, h.lipschitz_step]
  exact ⟨by linarith [h.component_nonneg n], le_rfl⟩

theorem Seed.initial_lipschitz : (h.lipschitzSeq 0 : ℝ) ≤ 1/8 := by
  rw [h.lipschitz_formula]
  exact (h.local_margins 0).2.1

theorem Seed.total_budgets (n : ℕ) :
    (∑ i ∈ Finset.range n, componentSeq C γ q d i) ≤ 2*componentSeq C γ q d 0 ∧
      (NearIdentity.lipBudget h.lipschitzSeq n : ℝ) ≤ 1/2 ∧
      NearIdentity.lipBudget h.lipschitzSeq n < 1 := by
  exact ⟨finite_dyadic_sum (h.component_nonneg 0) (fun i => (h.budget_decay i).1) n,
    dyadic_lip_budget (fun i => (h.budget_decay i).2) h.initial_lipschitz n⟩

omit h in
def controlRadiusSeq (R : ℝ) : ℕ → ℝ
  | 0 => R
  | n+1 => radiusSeq R n/2

theorem Seed.control_radius_le_initial (n : ℕ) : controlRadiusSeq R n ≤ R := by
  cases n with
  | zero => exact le_rfl
  | succ n =>
    change radiusSeq R n/2 ≤ R
    linarith [(h.radius_bounds n).1, (h.radius_bounds n).2.1]

theorem Seed.geometric_budgets {c ε : ℝ}
    (hc : R+2*componentSeq C γ q d 0 ≤ c)
    (hε : c+R+2*componentSeq C γ q d 0 ≤ ε) (n : ℕ) :
    (∑ i ∈ Finset.range n, componentSeq C γ q d i) ≤ c-controlRadiusSeq R n ∧
      c+radiusSeq R n+(∑ i ∈ Finset.range n, componentSeq C γ q d i) ≤ ε := by
  have hb := (h.total_budgets n).1
  constructor
  · linarith [h.control_radius_le_initial n]
  · linarith [(h.radius_bounds n).2.1]

end ABCFlow.Moser.Geometric

