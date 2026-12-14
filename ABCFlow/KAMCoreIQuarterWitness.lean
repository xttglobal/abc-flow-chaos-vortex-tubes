/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIExistence

/-! Retain the actual quarter-hit witness needed by derivative symmetries,
rather than recovering it from the weaker full-orbit existential. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIC0
open Set KAM

theorem core_i_quarter_hit_exists :
    ∃ b ∈ Family.bracket, ∃ t ∈ Icc ((Family.centerTime : ℝ)-Family.delta)
      ((Family.centerTime : ℝ)+Family.delta),
      scaledFlow t (chart .i ![0,b]) 0 = 0 ∧
      scaledFlow t (chart .i ![0,b]) 2 = 1/2 ∧
      0 < 4*t ∧ 4*t ∈ periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) := by
  have hb : (bLo : ℝ) ≤ bHi := by exact_mod_cast (show bLo ≤ bHi by decide +kernel)
  have hp : (0 : ℝ) < (Family.centerTime : ℝ)-Family.delta := by
    exact_mod_cast (show 0 < Family.centerTime-Family.delta by decide +kernel)
  obtain ⟨b, hb', t, ht, hx, hz, hpos, hc⟩ := core_i_exists_of_quarter_family
    bLo bHi ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta)
    hb hp (fun b hb => Family.crossing b hb) lower_sign upper_sign
  have h0 := congrArg (fun x : Space => x 0) (pi_smul_scaledFlow t (chart .i ![0,b]))
  have h2 := congrArg (fun x : Space => x 2) (pi_smul_scaledFlow t (chart .i ![0,b]))
  change Real.pi * scaledFlow t (chart .i ![0,b]) 0 = coverFlow t (physicalCoreIStart b) 0 at h0
  change Real.pi * scaledFlow t (chart .i ![0,b]) 2 = coverFlow t (physicalCoreIStart b) 2 at h2
  rw [hx] at h0
  rw [hz] at h2
  have hs0 := (mul_eq_zero.mp h0).resolve_left Real.pi_ne_zero
  have hs2 : scaledFlow t (chart .i ![0,b]) 2 = 1/2 := by
    apply mul_left_cancel₀ Real.pi_ne_zero
    nlinarith [h2]
  exact ⟨b, hb', t, ht, hs0, hs2, hpos, period_mem_of_hit b hb' t ht hx, hc⟩

end ABCFlow.KAMCoreIC0
