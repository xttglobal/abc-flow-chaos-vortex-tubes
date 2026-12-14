/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserIntegerScale

/-! Explicit scalar recurrences preserve the integer-power scale invariants.
No analytic family, scalar supremum or future map defines these sequences. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

def lossSeq (q : ℝ) : ℕ → ℝ
  | 0 => q
  | n+1 => lossSeq q n/2

def ratioSeq (z : ℝ) : ℕ → ℝ
  | 0 => z
  | n+1 => ratioSeq z n/8

def rootSeq (x z : ℝ) : ℕ → ℝ
  | 0 => x
  | n+1 => ratioSeq z n*rootSeq x z n

theorem loss_seq_bounds {q : ℝ} (hq : 0<q) (hq1 : q≤1) (n : ℕ) :
    0<lossSeq q n ∧ lossSeq q n≤1 := by
  induction n with
  | zero => exact ⟨hq,hq1⟩
  | succ n ih =>
    change 0<lossSeq q n/2 ∧ lossSeq q n/2≤1
    exact ⟨div_pos ih.1 (by norm_num),by linarith [ih.2]⟩

theorem scalar_seq_invariants {x z : ℝ}
    (hx : 0<x) (hz : 0<z) (hzsmall : z≤1/4096) (hxz : x≤z^4) (n : ℕ) :
    0<ratioSeq z n ∧ ratioSeq z n≤1/4096 ∧
      0<rootSeq x z n ∧ rootSeq x z n≤(ratioSeq z n)^4 := by
  induction n with
  | zero => exact ⟨hz,hzsmall,hx,hxz⟩
  | succ n ih =>
    change 0<ratioSeq z n/8 ∧ ratioSeq z n/8≤1/4096 ∧
      0<ratioSeq z n*rootSeq x z n ∧ ratioSeq z n*rootSeq x z n≤(ratioSeq z n/8)^4
    exact ⟨div_pos ih.1 (by norm_num),by linarith [ih.2.1],mul_pos ih.1 ih.2.2.1,
      integer_scale_invariant ih.1.le ih.2.1 ih.2.2.2⟩

theorem scalar_seq_caps {x z : ℝ}
    (hx : 0<x) (hz : 0<z) (hzsmall : z≤1/4096) (hxz : x≤z^4) (n : ℕ) :
    ratioSeq z n≤1/8 ∧ rootSeq x z n≤1 := by
  have hi := scalar_seq_invariants hx hz hzsmall hxz n
  have hz1 : ratioSeq z n≤1 := by linarith [hi.2.1]
  exact ⟨by linarith [hi.2.1],hi.2.2.2.trans (pow_le_one₀ hi.1.le hz1)⟩

theorem coefficient_seq_succ (C γ q : ℝ) (n : ℕ) :
    coefficientBudget C γ (lossSeq q (n+1))=128*coefficientBudget C γ (lossSeq q n) :=
  coefficient_budget_halving C γ (lossSeq q n)

theorem threshold_seq {C γ q z : ℝ}
    (hsmall : 6*((192+8*|γ|)*coefficientBudget C γ q)*z^3≤1) (n : ℕ) :
    6*((192+8*|γ|)*coefficientBudget C γ (lossSeq q n))*(ratioSeq z n)^3≤1 := by
  induction n with
  | zero => exact hsmall
  | succ n ih =>
    rw [coefficient_seq_succ,ratioSeq]
    calc
      _=(6*((192+8*|γ|)*coefficientBudget C γ (lossSeq q n))*(ratioSeq z n)^3)/4 := by ring
      _≤1 := by linarith

theorem scalar_seq_contraction {C γ q x z : ℝ}
    (hC : 0≤C) (hq : 0<q) (hq1 : q≤1) (hx : 0<x) (hz : 0<z)
    (hzsmall : z≤1/4096) (hxz : x≤z^4)
    (hsmall : 6*((192+8*|γ|)*coefficientBudget C γ q)*z^3≤1) (n : ℕ) :
    ((192+8*|γ|)*coefficientBudget C γ (lossSeq q n))*
      ((rootSeq x z n)^9*(rootSeq x z (n+1))^6+
       ((rootSeq x z n)^9)^2/(rootSeq x z n)^6+
       (rootSeq x z n)^9*((rootSeq x z (n+1))^6/(rootSeq x z n)^6)^2)≤
      (rootSeq x z (n+1))^9/2 := by
  have hi := scalar_seq_invariants hx hz hzsmall hxz n
  have hqn := loss_seq_bounds hq hq1 n
  have hJ : 0≤coefficientBudget C γ (lossSeq q n) := le_trans (by norm_num)
    (coefficient_budget_one (γ := γ) hC hqn.1 hqn.2)
  exact integer_scale_contraction hi.2.2.1 hi.1.le (by linarith [hi.2.1]) hi.2.2.2
    (by positivity) (threshold_seq hsmall n)

theorem scalar_seq_local_margins {C γ q x z : ℝ}
    (hC : 0≤C) (hq : 0<q) (hq1 : q≤1) (hx : 0<x) (hz : 0<z)
    (hzsmall : z≤1/4096) (hxz : x≤z^4)
    (hsmall : 6*((192+8*|γ|)*coefficientBudget C γ q)*z^3≤1) (n : ℕ) :
    coefficientBudget C γ (lossSeq q n)*(rootSeq x z n)^9≤(rootSeq x z n)^6/16 ∧
      (rootSeq x z (n+1))^6≤(rootSeq x z n)^6/8 ∧ (rootSeq x z n)^6≤1 := by
  have hi := scalar_seq_invariants hx hz hzsmall hxz n
  have hqn := loss_seq_bounds hq hq1 n
  exact integer_scale_local_margins hi.2.2.1 hi.1.le (by linarith [hi.2.1]) hi.2.2.2
    (coefficient_budget_one (γ := γ) hC hqn.1 hqn.2) (abs_nonneg γ) (threshold_seq hsmall n)

end ABCFlow.Moser

