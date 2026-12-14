/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TrigInterval
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-! Unoriented linear rotation from an actual determinant-one return trace.

This scalar interface performs no numerical evaluation of arccos. Rational
endpoint consumers supply certified cosine inequalities on the branch [0,pi].
Matrix/return-map trace identification and numerical certificates are separate.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set

def unorientedRotation (tr : ℝ) : ℝ :=
  Real.arccos (tr / 2) / (2 * Real.pi)

theorem unorientedRotation_mem_of_cos_bounds (tr a b : ℝ)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1/2)
    (hl : Real.cos (2 * Real.pi * b) ≤ tr/2)
    (hu : tr/2 ≤ Real.cos (2 * Real.pi * a)) :
    unorientedRotation tr ∈ Icc a b := by
  have hd : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  have hA0 : 0 ≤ 2 * Real.pi * a := mul_nonneg hd.le ha
  have hB0 : 0 ≤ 2 * Real.pi * b := mul_nonneg hd.le (ha.trans hab)
  have hApi : 2 * Real.pi * a ≤ Real.pi := by
    have h := mul_le_mul_of_nonneg_left (hab.trans hb) hd.le
    nlinarith only [h]
  have hBpi : 2 * Real.pi * b ≤ Real.pi := by
    have h := mul_le_mul_of_nonneg_left hb hd.le
    nlinarith only [h]
  have hLower := Real.arccos_le_arccos hu
  have hUpper := Real.arccos_le_arccos hl
  rw [Real.arccos_cos hA0 hApi] at hLower
  rw [Real.arccos_cos hB0 hBpi] at hUpper
  change a ≤ Real.arccos (tr/2)/(2*Real.pi) ∧
    Real.arccos (tr/2)/(2*Real.pi) ≤ b
  constructor
  · apply (le_div_iff₀ hd).mpr
    nlinarith only [hLower]
  · apply (div_le_iff₀ hd).mpr
    nlinarith only [hUpper]

theorem unorientedRotation_cos (tr : ℝ) (hl : -2 ≤ tr) (hu : tr ≤ 2) :
    Real.cos (2 * Real.pi * unorientedRotation tr) = tr/2 := by
  have hd : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  change Real.cos ((2*Real.pi)*(Real.arccos (tr/2)/(2*Real.pi))) = tr/2
  rw [mul_comm (2*Real.pi), div_mul_cancel₀ _ hd.ne']
  exact Real.cos_arccos (by linarith) (by linarith)

theorem unorientedRotation_mem_Ioo (tr : ℝ) (hl : -2 < tr) (hu : tr < 2) :
    unorientedRotation tr ∈ Ioo (0 : ℝ) (1/2) := by
  have hd : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  have hθ0 : 0 < Real.arccos (tr/2) := Real.arccos_pos.mpr (by linarith)
  have hθpi : Real.arccos (tr/2) < Real.pi := Real.arccos_lt_pi.mpr (by linarith)
  change 0 < Real.arccos (tr/2)/(2*Real.pi) ∧
    Real.arccos (tr/2)/(2*Real.pi) < 1/2
  constructor
  · exact div_pos hθ0 hd
  · apply (div_lt_iff₀ hd).mpr
    nlinarith only [hθpi]

end ABCFlow.KAM
