/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricGates
import ABCFlow.MoserScheduleDomains

/-! Concrete geometric sequences preserve the sharp small-twist gates. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser.Geometric

structure Seed (C γ q R d : ℝ) : Prop where
  C_nonneg : 0 ≤ C
  q_pos : 0 < q
  q_le_one : q ≤ 1
  radius_pos : 0 < R
  radius_le_one : R ≤ 1
  error_nonneg : 0 ≤ d
  twist_cap : |γ| *coefficientBudget C γ q*R ≤ 1/8192
  error_cap : coefficientBudget C γ q*d/R ≤ errorRatio/576

def radiusSeq (R : ℝ) (n : ℕ) : ℝ := R*radiusRatio^n
def errorSeq (d : ℝ) (n : ℕ) : ℝ := d*errorRatio^n

theorem radius_seq_step (R : ℝ) (n : ℕ) :
    radiusSeq R (n+1) = radiusRatio*radiusSeq R n := by
  simp only [radiusSeq, pow_succ]
  ring

theorem error_seq_step (d : ℝ) (n : ℕ) :
    errorSeq d (n+1) = errorRatio*errorSeq d n := by
  simp only [errorSeq, pow_succ]
  ring

variable {C γ q R d : ℝ} (h : Seed C γ q R d)
include h

theorem Seed.radius_bounds (n : ℕ) :
    0 < radiusSeq R n ∧ radiusSeq R n ≤ R ∧ radiusSeq R n ≤ 1 := by
  have hp := pow_pos ratio_bounds.1 n
  have hn : radiusRatio^n ≤ 1 :=
    pow_le_one₀ ratio_bounds.1.le (by linarith [ratio_bounds.2.1])
  have hle : radiusSeq R n ≤ R := by
    simpa only [radiusSeq, mul_one] using mul_le_mul_of_nonneg_left hn h.radius_pos.le
  exact ⟨mul_pos h.radius_pos hp, hle, hle.trans h.radius_le_one⟩

theorem Seed.error_seq_nonneg (n : ℕ) : 0 ≤ errorSeq d n :=
  mul_nonneg h.error_nonneg (pow_nonneg ratio_bounds.2.2.1.le n)

theorem Seed.coefficient_nonneg (n : ℕ) :
    0 ≤ coefficientBudget C γ (lossSeq q n) :=
  le_trans (by norm_num) (coefficient_budget_one h.C_nonneg
    (loss_seq_bounds h.q_pos h.q_le_one n).1
    (loss_seq_bounds h.q_pos h.q_le_one n).2)

theorem Seed.gates (n : ℕ) :
    |γ| *coefficientBudget C γ (lossSeq q n)*radiusSeq R n ≤ 1/8192 ∧
      coefficientBudget C γ (lossSeq q n)*errorSeq d n/radiusSeq R n ≤ errorRatio/576 := by
  induction n with
  | zero => simpa only [lossSeq, radiusSeq, errorSeq, pow_zero, mul_one] using
      And.intro h.twist_cap h.error_cap
  | succ n ih =>
    rw [coefficient_seq_succ, radius_seq_step, error_seq_step]
    exact propagate_gates (h.radius_bounds n).1 ih.1 ih.2

theorem Seed.sharp_contraction (n : ℕ) :
    8*|γ| *coefficientBudget C γ (lossSeq q n)*errorSeq d n*radiusSeq R (n+1) +
      144*coefficientBudget C γ (lossSeq q n)*(errorSeq d n)^2/radiusSeq R n +
      48*errorSeq d n*(radiusSeq R (n+1)/radiusSeq R n)^2 ≤ errorSeq d (n+1) := by
  rw [radius_seq_step, error_seq_step]
  exact Geometric.sharp_contraction (h.error_seq_nonneg n) (h.radius_bounds n).1
    (h.gates n).1 (h.gates n).2

theorem Seed.local_margins (n : ℕ) :
    coefficientBudget C γ (lossSeq q n)*errorSeq d n ≤ radiusSeq R n/16 ∧
      5*coefficientBudget C γ (lossSeq q n)*errorSeq d n/radiusSeq R n ≤ 1/8 ∧
      radiusSeq R (n+1) ≤ radiusSeq R n/8 := by
  rw [radius_seq_step]
  exact Geometric.local_margins (h.radius_bounds n).1 (h.gates n).2

theorem Seed.angular_reserve (hinit : (1+|γ|)*R ≤ 8*q) (n : ℕ) :
    (1+|γ|)*radiusSeq R n ≤ 8*lossSeq q n := by
  induction n with
  | zero => simpa only [radiusSeq, pow_zero, mul_one, lossSeq] using hinit
  | succ n ih =>
    rw [radius_seq_step, lossSeq]
    exact angular_reserve_step (h.radius_bounds n).1.le (abs_nonneg γ) ih

end ABCFlow.Moser.Geometric

