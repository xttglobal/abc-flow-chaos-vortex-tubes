/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserScalarSequences

/-! Concrete positive widths and radii with the two control-domain indices.
The limiting angular reserve is positive; no open limiting radial disk is claimed. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

structure ScaleSeed (C γ q x z : ℝ) : Prop where
  C_nonneg : 0≤C
  q_pos : 0<q
  q_le_one : q≤1
  x_pos : 0<x
  z_pos : 0<z
  z_small : z≤1/4096
  x_le : x≤z^4
  threshold : 6*((192+8*|γ|)*coefficientBudget C γ q)*z^3≤1

def analyticWidth (a q : ℝ) (n : ℕ) : ℝ := a+16*lossSeq q n
def analyticRadius (x z : ℝ) (n : ℕ) : ℝ := (rootSeq x z n)^6
def errorSize (x z : ℝ) (n : ℕ) : ℝ := (rootSeq x z n)^9
def controlWidth (a q : ℝ) : ℕ → ℝ
  | 0 => analyticWidth a q 0
  | n+1 => analyticWidth a q n-2*lossSeq q n
def controlRadius (x z : ℝ) : ℕ → ℝ
  | 0 => analyticRadius x z 0
  | n+1 => analyticRadius x z n/2

theorem analytic_width_step (a q : ℝ) (n : ℕ) :
    analyticWidth a q (n+1)=analyticWidth a q n-8*lossSeq q n := by
  simp only [analyticWidth,lossSeq]
  ring

theorem ScaleSeed.width_lower {C γ q x z a : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    a<analyticWidth a q n ∧ a<controlWidth a q n := by
  have hp := (loss_seq_bounds h.q_pos h.q_le_one n).1
  constructor
  · dsimp [analyticWidth]; linarith
  · cases n with
    | zero => dsimp [controlWidth,analyticWidth,lossSeq]; linarith [h.q_pos]
    | succ n =>
      dsimp [controlWidth,analyticWidth]
      have hh := (loss_seq_bounds h.q_pos h.q_le_one n).1
      linarith

theorem ScaleSeed.radius_bounds {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    0<analyticRadius x z n ∧ analyticRadius x z n≤1 ∧
      analyticRadius x z (n+1)≤analyticRadius x z n/8 := by
  have hi := scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le n
  have hm := scalar_seq_local_margins h.C_nonneg h.q_pos h.q_le_one h.x_pos h.z_pos
    h.z_small h.x_le h.threshold n
  exact ⟨pow_pos hi.2.2.1 6,hm.2.2,hm.2.1⟩

theorem ScaleSeed.radius_le_initial {C γ q x z : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    analyticRadius x z n≤analyticRadius x z 0 := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    have hh := h.radius_bounds n
    linarith [hh.1,hh.2.2]

theorem ScaleSeed.domain_inclusions {C γ q x z a : ℝ} (h : ScaleSeed C γ q x z) (n : ℕ) :
    analyticWidth a q n≤controlWidth a q n ∧ analyticRadius x z n≤controlRadius x z n ∧
    controlWidth a q (n+1)≤controlWidth a q n ∧ controlRadius x z (n+1)≤controlRadius x z n := by
  cases n with
  | zero =>
    have hr := (h.radius_bounds 0).1
    refine ⟨le_rfl,le_rfl,?_,?_⟩
    · dsimp [controlWidth,analyticWidth,lossSeq]; linarith [h.q_pos]
    · change analyticRadius x z 0/2≤analyticRadius x z 0; linarith
  | succ n =>
    have hq := (loss_seq_bounds h.q_pos h.q_le_one n).1
    have hr := h.radius_bounds n
    refine ⟨?_,?_,?_,?_⟩
    · rw [analytic_width_step,controlWidth]; linarith
    · change analyticRadius x z (n+1)≤analyticRadius x z n/2
      linarith [hr.1,hr.2.2]
    · simp only [controlWidth,analyticWidth,lossSeq]
      linarith
    · change analyticRadius x z (n+1)/2≤analyticRadius x z n/2
      linarith [hr.1,hr.2.2]

theorem ScaleSeed.control_radius_le_initial {C γ q x z : ℝ}
    (h : ScaleSeed C γ q x z) (n : ℕ) : controlRadius x z n≤analyticRadius x z 0 := by
  cases n with
  | zero => exact le_rfl
  | succ n =>
    change analyticRadius x z n/2≤analyticRadius x z 0
    have hh := h.radius_le_initial n
    linarith [(h.radius_bounds n).1]

theorem ScaleSeed.angular_reserve {C γ q x z : ℝ} (h : ScaleSeed C γ q x z)
    (hinit : (1+|γ|)*analyticRadius x z 0≤8*q) (n : ℕ) :
    (1+|γ|)*analyticRadius x z n≤8*lossSeq q n := by
  induction n with
  | zero => exact hinit
  | succ n ih =>
    have hq := (loss_seq_bounds h.q_pos h.q_le_one n).1
    have hh := mul_le_mul_of_nonneg_left (h.radius_bounds n).2.2
      (show 0≤1+|γ| by positivity)
    change (1+|γ|)*analyticRadius x z (n+1)≤8*(lossSeq q n/2)
    nlinarith only [hh,ih,hq]

end ABCFlow.Moser

