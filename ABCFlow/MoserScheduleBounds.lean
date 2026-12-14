/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserScheduleDomains
import ABCFlow.MoserFiniteBudgets

/-! The concrete correction budgets decay despite growth of the Fourier loss.
These are finite cumulative estimates for the actual prescribed scalar schedule. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser

def componentSeq (C γ q x z : ℝ) (n : ℕ) : ℝ :=
  coefficientBudget C γ (lossSeq q n)*(rootSeq x z n)^9

theorem ScaleSeed.coefficient_nonneg {C γ q x z : ℝ}
    (h : ScaleSeed C γ q x z) (n : ℕ) : 0≤coefficientBudget C γ (lossSeq q n) :=
  le_trans (by norm_num) (coefficient_budget_one h.C_nonneg
    (loss_seq_bounds h.q_pos h.q_le_one n).1 (loss_seq_bounds h.q_pos h.q_le_one n).2)

def ScaleSeed.lipschitzSeq {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) : ℝ≥0 :=
  ⟨5*coefficientBudget C γ (lossSeq q n)*(rootSeq x z n)^3,
    mul_nonneg (mul_nonneg (by norm_num) (h.coefficient_nonneg n))
      (pow_nonneg (scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le n).2.2.1.le 3)⟩

theorem ScaleSeed.lipschitz_formula {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    (h.lipschitzSeq n : ℝ)=
      5*coefficientBudget C γ (lossSeq q n)*errorSize x z n/analyticRadius x z n := by
  have hx := (scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le n).2.2.1.ne'
  change 5*coefficientBudget C γ (lossSeq q n)*(rootSeq x z n)^3 =
    5*coefficientBudget C γ (lossSeq q n)*(rootSeq x z n)^9/(rootSeq x z n)^6
  field_simp [hx]
  <;> ring

theorem component_seq_succ (C γ q x z : ℝ) (n : ℕ) :
    componentSeq C γ q x z (n+1)=
      (128*(ratioSeq z n)^9)*componentSeq C γ q x z n := by
  simp only [componentSeq,coefficient_seq_succ,rootSeq]
  ring

theorem ScaleSeed.lipschitz_succ {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    (h.lipschitzSeq (n+1) : ℝ)=(128*(ratioSeq z n)^3)*(h.lipschitzSeq n : ℝ) := by
  change 5*coefficientBudget C γ (lossSeq q (n+1))*(rootSeq x z (n+1))^3 =
    (128*(ratioSeq z n)^3)*(5*coefficientBudget C γ (lossSeq q n)*(rootSeq x z n)^3)
  rw [coefficient_seq_succ,rootSeq]
  ring

theorem ratio_budget_bounds {z : ℝ} (hz : 0≤z) (hz8 : z≤1/8) :
    128*z^3≤1/4 ∧ 128*z^9≤1/4 := by
  have hh := pow_le_pow_left₀ hz hz8 3
  norm_num at hh
  have hp : z^9≤z^3 := pow_le_pow_of_le_one hz (by linarith) (by norm_num)
  constructor <;> linarith

theorem ScaleSeed.component_nonneg {C γ q x z : ℝ}
    (h : ScaleSeed C γ q x z) (n : ℕ) : 0≤componentSeq C γ q x z n :=
  mul_nonneg (h.coefficient_nonneg n)
    (pow_nonneg (scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le n).2.2.1.le 9)

theorem ScaleSeed.budget_decay {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    componentSeq C γ q x z (n+1)≤componentSeq C γ q x z n/2 ∧
      (h.lipschitzSeq (n+1) : ℝ)≤(h.lipschitzSeq n : ℝ)/2 := by
  have hi := scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le n
  have hc := scalar_seq_caps h.x_pos h.z_pos h.z_small h.x_le n
  have hb := ratio_budget_bounds hi.1.le hc.1
  rw [component_seq_succ,h.lipschitz_succ]
  constructor
  · have hh := mul_le_mul_of_nonneg_right
      (hb.2.trans (show (1/4 : ℝ)≤1/2 by norm_num)) (h.component_nonneg n)
    linarith only [hh]
  · have hh := mul_le_mul_of_nonneg_right
      (hb.1.trans (show (1/4 : ℝ)≤1/2 by norm_num)) (h.lipschitzSeq n).coe_nonneg
    linarith only [hh]

theorem ScaleSeed.initial_lipschitz {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) :
    (h.lipschitzSeq 0 : ℝ)≤1/8 := by
  have hJ : 0≤coefficientBudget C γ q := h.coefficient_nonneg 0
  have hz1 : z≤1 := by linarith [h.z_small]
  have hz4 : z^4≤z := by
    simpa only [pow_one] using pow_le_pow_of_le_one h.z_pos.le hz1 (show 1≤4 by norm_num)
  have hxz : x^3≤z^3 := pow_le_pow_left₀ h.x_pos.le (h.x_le.trans hz4) 3
  have hp := mul_le_mul_of_nonneg_left hxz hJ
  have hb : 40≤6*(192+8*|γ|) := by linarith [abs_nonneg γ]
  have hm := mul_le_mul_of_nonneg_right hb (mul_nonneg hJ (pow_nonneg h.z_pos.le 3))
  have ht := h.threshold
  change 5*coefficientBudget C γ q*x^3≤1/8
  nlinarith only [hp,hm,ht]

theorem ScaleSeed.total_budgets {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    (∑ i∈Finset.range n, componentSeq C γ q x z i)≤2*componentSeq C γ q x z 0 ∧
      (NearIdentity.lipBudget h.lipschitzSeq n : ℝ)≤1/2 ∧
      NearIdentity.lipBudget h.lipschitzSeq n<1 := by
  exact ⟨finite_dyadic_sum (h.component_nonneg 0) (fun i => (h.budget_decay i).1) n,
    dyadic_lip_budget (fun i => (h.budget_decay i).2) h.initial_lipschitz n⟩

end ABCFlow.Moser

