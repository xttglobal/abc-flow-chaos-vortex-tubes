/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularCartesian

/-! Uniform complex annular domain bounds and a positive scalar cutoff.
The cutoff is expressed in the supplied analytic radius and error constants. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular

theorem center_disk_norm_bounds {c t : ℝ} {y : ℂ}
    (hc1 : 1 ≤ c) (hc2 : c ≤ 2) (ht : t ≤ 1/2) (hy : ‖y-(c : ℂ)‖ ≤ t) :
    (1/2 : ℝ) ≤ ‖y‖ ∧ ‖y‖ ≤ 3 := by
  have hc : ‖(c : ℂ)‖=c := Complex.norm_of_nonneg (by linarith)
  have hu : ‖y‖ ≤ ‖y-(c : ℂ)‖+c := by
    simpa only [sub_add_cancel, hc] using norm_add_le (y-(c : ℂ)) (c : ℂ)
  have hl := norm_sub_norm_le (c : ℂ) y
  rw [hc, norm_sub_rev] at hl
  constructor <;> linarith

theorem physical_radius_of_strip_budget {ρ M s r : ℝ}
    (hρ : 0 ≤ ρ) (hM : 0 ≤ M) (hs : 0 ≤ s) (hdom : ρ*M*Real.exp s ≤ r) :
    ρ*M ≤ r := by
  have he : 1 ≤ Real.exp s := by
    simpa only [Real.exp_zero] using Real.exp_le_exp_of_le hs
  have hh := mul_le_mul_of_nonneg_left he (mul_nonneg hρ hM)
  have hle : ρ*M ≤ ρ*M*Real.exp s := by simpa only [mul_one] using hh
  exact hle.trans hdom

theorem power_cap_of_linear_cap {B ε t : ℝ} (hB : 0 ≤ B)
    (ht : 0 ≤ t) (ht1 : t ≤ 1) (hcap : t ≤ ε/(1+B)) (n : ℕ) :
    B*t^(n+1) ≤ ε := by
  have hd : 0 < 1+B := by positivity
  have hh := (le_div_iff₀ hd).mp hcap
  have hb : B*t ≤ ε := by nlinarith only [hh, ht]
  have hp : t^(n+1) ≤ t := by
    rw [pow_succ]
    simpa only [one_mul] using
      mul_le_mul_of_nonneg_right (pow_le_one₀ ht ht1 (n := n)) ht
  exact (mul_le_mul_of_nonneg_left hp hB).trans hb

theorem exists_uniform_annular_cutoff {r M s H L : ℝ}
    (hr : 0 < r) (hM : 0 ≤ M) (hH : 0 ≤ H) (hL : 0 ≤ L) :
    ∃ t0 : ℝ, 0 < t0 ∧ ∀ t : ℝ, 0 < t → t ≤ t0 →
      t ≤ 1/2 ∧ t^2*M*Real.exp s ≤ r ∧ H*t^4 ≤ 1/2 ∧ L*t^6 ≤ 1 := by
  let t0 := min (1/2 : ℝ)
    (min (r/(1+M*Real.exp s)) (min ((1/2)/(1+H)) (1/(1+L))))
  have hME : 0 ≤ M*Real.exp s := mul_nonneg hM (Real.exp_pos s).le
  have ht0 : 0 < t0 := by
    dsimp [t0]
    positivity
  refine ⟨t0,ht0,?_⟩
  intro t ht htt0
  have hh : t ≤ 1/2 ∧ t ≤ r/(1+M*Real.exp s) ∧
      t ≤ (1/2)/(1+H) ∧ t ≤ 1/(1+L) := by
    simpa only [t0, le_min_iff] using htt0
  have ht1 : t ≤ 1 := by linarith [hh.1]
  refine ⟨hh.1,?_,?_,?_⟩
  · have hd := power_cap_of_linear_cap hME ht.le ht1 hh.2.1 1
    convert hd using 1 <;> ring
  · exact power_cap_of_linear_cap hH ht.le ht1 hh.2.2.1 3
  · exact power_cap_of_linear_cap hL ht.le ht1 hh.2.2.2 5

end ABCFlow.Annular

