/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularDomainBounds

/-! Fixed radial comparison disks and a separate positive twist cutoff.
These scalar gates do not by themselves establish a derivative of the lift. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular

theorem wide_band_disk_norm_bounds {y : ℝ} {z : ℂ}
    (hy1 : 1/2 ≤ y) (hy2 : y ≤ 5/2) (hz : ‖z-(y : ℂ)‖ ≤ 1/4) :
    (1/4 : ℝ) ≤ ‖z‖ ∧ ‖z‖ ≤ 3 := by
  have hy : ‖(y : ℂ)‖=y := Complex.norm_of_nonneg (by linarith)
  have hu : ‖z‖ ≤ ‖z-(y : ℂ)‖+y := by
    simpa only [sub_add_cancel,hy] using norm_add_le (z-(y : ℂ)) (y : ℂ)
  have hl := norm_sub_norm_le (y : ℂ) z
  rw [hy,norm_sub_rev] at hl
  constructor <;> linarith

theorem exists_wide_twist_cutoff {τ L : ℝ} (hτ : τ ≠ 0) (hL : 0 ≤ L) :
    ∃ t0 : ℝ, 0 < t0 ∧ ∀ t : ℝ, 0 < t → t ≤ t0 →
      t ≤ 1/2 ∧ 4*L*t^2 ≤ |τ|/2 := by
  let t0 : ℝ := min (1/2) ((|τ|/2)/(1+4*L))
  have ht0 : 0 < t0 := by
    dsimp [t0]
    exact lt_min (by norm_num)
      (div_pos (div_pos (abs_pos.mpr hτ) (by norm_num)) (by positivity))
  refine ⟨t0,ht0,?_⟩
  intro t ht htt0
  have hhalf : t ≤ 1/2 := htt0.trans (min_le_left _ _)
  refine ⟨hhalf,?_⟩
  exact power_cap_of_linear_cap (B := 4*L) (by positivity) ht.le
    (by linarith) (htt0.trans (min_le_right _ _)) 1

end ABCFlow.Annular

