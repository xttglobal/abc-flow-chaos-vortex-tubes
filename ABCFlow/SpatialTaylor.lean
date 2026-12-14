/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticEnclosure
import ABCFlow.AnalyticTime
import Mathlib.Analysis.SpecificLimits.Normed

/-! Spatial Taylor series with a global exponential derivative majorant.

The coefficients are the actual iterated Fréchet derivatives, normalized by
factorials. Taylor's theorem on real line segments identifies the series
with the original function at every real displacement. No analyticity
criterion or convergence of a merely formal expansion is assumed.
-/

set_option autoImplicit false

namespace ABCFlow.SpatialTaylor

open Filter
open scoped Topology NNReal ENNReal ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

noncomputable def series (f : E → ℝ) (x : E) : FormalMultilinearSeries ℝ E ℝ :=
  fun n => ((n.factorial : ℝ)⁻¹) • iteratedFDeriv ℝ n f x

theorem series_apply (f : E → ℝ) (x h : E) (n : ℕ) :
    series f x n (fun _ => h) =
      iteratedFDeriv ℝ n f x (fun _ => h) / n.factorial := by
  simp only [series, smul_apply, smul_eq_mul, div_eq_mul_inv]
  ring

theorem iteratedDeriv_line {f : E → ℝ} (n : ℕ) (hf : ContDiff ℝ n f)
    (x h : E) (s : ℝ) :
    iteratedDeriv n (fun r : ℝ => f (x + r • h)) s =
      iteratedFDeriv ℝ n f (x + s • h) (fun _ : Fin n => h) := by
  let L : ℝ →L[ℝ] E := ContinuousLinearMap.toSpanSingleton ℝ h
  have hg : ContDiff ℝ n (fun y : E => f (x + y)) :=
    hf.comp (contDiff_const.add contDiff_id)
  have he := L.iteratedFDeriv_comp_right hg s (i := n) le_rfl
  have ha := congrArg (fun M => M (fun _ : Fin n => (1 : ℝ))) he
  rw [iteratedFDeriv_comp_add_left] at ha
  simpa only [iteratedDeriv_eq_iteratedFDeriv, Function.comp_def,
    ContinuousMultilinearMap.compContinuousLinearMap_apply, L,
    ContinuousLinearMap.toSpanSingleton_apply, one_smul] using! ha

/-- A sharp factorial remainder along any real line segment. -/
theorem remainder_le {f : E → ℝ} (hf : ∀ n : ℕ, ContDiff ℝ n f)
    (x h : E) (N : ℕ) {B : ℝ}
    (hb : ∀ s ∈ Set.uIoo (0 : ℝ) 1,
      ‖iteratedFDeriv ℝ (N + 1) f (x + s • h)‖ ≤ B) :
    ‖f (x + h) - ∑ n ∈ Finset.range (N + 1), series f x n (fun _ => h)‖ ≤
      B * ‖h‖ ^ (N + 1) / (N + 1).factorial := by
  let g : ℝ → ℝ := fun s => f (x + s • h)
  have hg (n : ℕ) : ContDiff ℝ n g :=
    (hf n).comp (contDiff_const.add (contDiff_id.smul contDiff_const))
  have h01 : (0 : ℝ) ≠ 1 := by norm_num
  obtain ⟨s, hs, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (f := g) (n := N) h01 (hg (N + 1)).contDiffOn
  have hw (k : ℕ) : iteratedDerivWithin k g (Set.uIcc 0 1) 0 = iteratedDeriv k g 0 :=
    iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc h01) (hg k).contDiffAt
      Set.left_mem_uIcc
  have hd (k : ℕ) (s : ℝ) := iteratedDeriv_line k (hf k) x h s
  have hpoly : taylorWithinEval g N (Set.uIcc 0 1) 0 1 =
      ∑ n ∈ Finset.range (N + 1), series f x n (fun _ => h) := by
    rw [taylor_within_apply]
    apply Finset.sum_congr rfl
    intro n hn
    rw [hw]
    change _ • iteratedDeriv n (fun s : ℝ => f (x + s • h)) 0 = _
    rw [hd]
    simp [series, smul_eq_mul]
  rw [hpoly] at he
  have hb' : ‖iteratedDeriv (N + 1) g s‖ ≤ B * ‖h‖ ^ (N + 1) := by
    change ‖iteratedDeriv (N + 1) (fun r : ℝ => f (x + r • h)) s‖ ≤ _
    rw [hd]
    calc
      _ ≤ ‖iteratedFDeriv ℝ (N + 1) f (x + s • h)‖ *
          ∏ _ : Fin (N + 1), ‖h‖ := ContinuousMultilinearMap.le_opNorm _ _
      _ ≤ B * ‖h‖ ^ (N + 1) := by
        simpa using mul_le_mul_of_nonneg_right (hb s hs)
          (show 0 ≤ ∏ _ : Fin (N + 1), ‖h‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  have he' : f (x + h) - ∑ n ∈ Finset.range (N + 1), series f x n (fun _ => h) =
      iteratedDeriv (N + 1) g s / (N + 1).factorial := by
    simpa [g] using he
  rw [he', norm_div, Real.norm_natCast]
  exact div_le_div_of_nonneg_right hb' (by positivity)

theorem series_norm_le {f : E → ℝ} {C A : ℝ} (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hb : ∀ n x, ‖iteratedFDeriv ℝ n f x‖ ≤ C * A ^ n) (x : E) (n : ℕ) :
    ‖series f x n‖ ≤ C * A ^ n / n.factorial := by
  rw [series, norm_smul, Real.norm_eq_abs, abs_inv,
    abs_of_nonneg (show 0 ≤ (n.factorial : ℝ) by positivity)]
  calc
    _ ≤ (n.factorial : ℝ)⁻¹ * (C * A ^ n) :=
      mul_le_mul_of_nonneg_left (hb n x) (by positivity)
    _ = _ := by ring

theorem series_summable_norm {f : E → ℝ} {C A : ℝ} (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hb : ∀ n x, ‖iteratedFDeriv ℝ n f x‖ ≤ C * A ^ n) (x : E) (r : ℝ)
    (hr : 0 ≤ r) : Summable (fun n => ‖series f x n‖ * r ^ n) := by
  apply ((Real.summable_pow_div_factorial (A * r)).mul_left C).of_nonneg_of_le
    (fun n => by positivity)
  intro n
  calc
    _ ≤ (C * A ^ n / n.factorial) * r ^ n :=
      mul_le_mul_of_nonneg_right (series_norm_le hC hA hb x n) (by positivity)
    _ = _ := by rw [mul_pow]; ring

/-- This global derivative majorant gives infinite real Taylor radius. -/
theorem series_radius_eq_top {f : E → ℝ} {C A : ℝ} (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hb : ∀ n x, ‖iteratedFDeriv ℝ n f x‖ ≤ C * A ^ n) (x : E) :
    (series f x).radius = ⊤ := by
  apply ENNReal.eq_top_of_forall_nnreal_le
  intro r
  exact (series f x).le_radius_of_summable_norm
    (series_summable_norm hC hA hb x r r.coe_nonneg)

/-- The infinite-radius series represents the original function everywhere. -/
theorem hasSum {f : E → ℝ} (hf : ∀ n : ℕ, ContDiff ℝ n f)
    {C A : ℝ} (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hb : ∀ n x, ‖iteratedFDeriv ℝ n f x‖ ≤ C * A ^ n) (x h : E) :
    HasSum (fun n => series f x n (fun _ => h)) (f (x + h)) := by
  have hs : Summable (fun n => series f x n (fun _ => h)) :=
    (series_summable_norm hC hA hb x ‖h‖ (norm_nonneg _)).of_norm_bounded
      (fun n => by simpa using (series f x n).le_opNorm (fun _ => h))
  have ht := hs.hasSum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  have hr := (((Real.summable_pow_div_factorial (A * ‖h‖)).tendsto_atTop_zero).const_mul C).comp
    (tendsto_add_atTop_nat 1)
  have he : Tendsto (fun N => ‖f (x + h) -
      ∑ n ∈ Finset.range (N + 1), series f x n (fun _ => h)‖) atTop (𝓝 0) := by
    apply squeeze_zero (fun _ => norm_nonneg _) _ (by simpa using hr)
    intro N
    calc
      _ ≤ (C * A ^ (N + 1)) * ‖h‖ ^ (N + 1) / (N + 1).factorial :=
        remainder_le hf x h N (fun s _ => hb (N + 1) (x + s • h))
      _ = C * ((A * ‖h‖) ^ (N + 1) / (N + 1).factorial) := by rw [mul_pow]; ring
  have he' := ((tendsto_const_nhds (x := f (x + h))).sub ht).norm
  have hz : ‖f (x + h) - ∑' n, series f x n (fun _ => h)‖ = 0 :=
    tendsto_nhds_unique he' he
  have hv := sub_eq_zero.mp (norm_eq_zero.mp hz)
  rw [hv]
  exact hs.hasSum

theorem hasFPowerSeriesOnBall {f : E → ℝ} (hf : ∀ n : ℕ, ContDiff ℝ n f)
    {C A : ℝ} (hC : 0 ≤ C) (hA : 0 ≤ A)
    (hb : ∀ n x, ‖iteratedFDeriv ℝ n f x‖ ≤ C * A ^ n) (x : E) :
    HasFPowerSeriesOnBall f (series f x) x ⊤ := by
  refine ⟨by rw [series_radius_eq_top hC hA hb], by simp, ?_⟩
  intro h _
  exact hasSum hf hC hA hb x h

end ABCFlow.SpatialTaylor

namespace ABCFlow.TimeTaylor

/-- Every positive time coefficient has its global spatial Taylor expansion. -/
theorem coefficient_hasSum_spatial (n : ℕ) (i : Fin 3) (x h : Space) :
    HasSum (fun m => SpatialTaylor.series (fun y => coefficient (n + 1) y i) x m
      (fun _ => h)) (coefficient (n + 1) (x + h) i) := by
  apply SpatialTaylor.hasSum (fun m => position_coefficient_contDiff (n + 1) i m)
    (C := 2 ^ (n + 1) / (n + 1)) (A := n + 1) (by positivity) (by positivity)
  intro m y
  convert position_coefficient_iteratedFDeriv_norm_le n m y i using 1 <;> ring

theorem coefficient_spatial_series_norm (n m : ℕ) (i : Fin 3) (x : Space) :
    ‖SpatialTaylor.series (fun y => coefficient (n + 1) y i) x m‖ ≤
      (2 ^ (n + 1) / (n + 1)) * (n + 1 : ℝ) ^ m / m.factorial := by
  apply SpatialTaylor.series_norm_le (by positivity) (by positivity)
  intro k y
  convert position_coefficient_iteratedFDeriv_norm_le n k y i using 1 <;> ring

end ABCFlow.TimeTaylor

