/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierStripOperator
import Mathlib.Topology.Order.Compact

/-! The actual uniform small-divisor condition has a closed frequency locus. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological
open Set

def rotationFrequencies (C : ℝ) : Set ℝ :=
  {ω | ∀ k : ℤ, k ≠ 0 → 1 ≤ (C * (k.natAbs : ℝ) ^ 2) * ‖divisor ω k‖}

theorem divisor_continuous (k : ℤ) : Continuous (fun ω : ℝ => divisor ω k) := by
  unfold divisor mode
  fun_prop

theorem rotation_frequencies_iff {C ω : ℝ} (hC : 0 ≤ C) :
    ω ∈ rotationFrequencies C ↔ RotationEstimate ω C := by
  constructor
  · intro hω
    have hn (k : ℤ) (hk : k ≠ 0) : divisor ω k ≠ 0 := by
      intro hz
      have hh := hω k hk
      rw [hz,norm_zero,mul_zero] at hh
      norm_num at hh
    refine ⟨hC,hn,?_⟩
    intro k hk
    rw [norm_inv]
    exact (inv_le_iff_one_le_mul₀ (norm_pos_iff.mpr (hn k hk))).mpr (hω k hk)
  · intro hω k hk
    have hh := hω.inverse_bound k hk
    rw [norm_inv] at hh
    exact (inv_le_iff_one_le_mul₀ (norm_pos_iff.mpr (hω.nonresonant k hk))).mp hh

theorem rotation_frequencies_closed (C : ℝ) : IsClosed (rotationFrequencies C) := by
  have he : rotationFrequencies C = ⋂ k : ℤ, ⋂ (_ : k ≠ 0),
      {ω : ℝ | 1 ≤ (C * (k.natAbs : ℝ) ^ 2) * ‖divisor ω k‖} := by
    ext ω
    simp only [rotationFrequencies,mem_setOf_eq,mem_iInter]
  rw [he]
  exact isClosed_iInter (fun k => isClosed_iInter (fun _ =>
    isClosed_le continuous_const (continuous_const.mul (divisor_continuous k).norm)))

theorem rotation_frequencies_compact (C a b : ℝ) :
    IsCompact (Icc a b ∩ rotationFrequencies C) :=
  isCompact_Icc.inter_right (rotation_frequencies_closed C)

end ABCFlow.Cohomological

