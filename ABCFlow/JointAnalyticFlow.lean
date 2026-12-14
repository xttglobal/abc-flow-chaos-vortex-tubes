/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointTaylor

/-! Joint real analyticity of the actual ABC cover flow at every physical time.

The local joint series is identified with the already-constructed ODE
solution. Finite compositions give spatial analyticity at arbitrary times;
the flow law then transports the local joint result to any center time.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter
open scoped Topology ContDiff

namespace JointTaylor

theorem coverFlow_eq_average (x : Space) (i : Fin 3) {t : ℝ} (ht : |t| < 1 / 2) :
    coverFlow t x i = x i + t * average i (t, x) := by
  rw [TimeTaylor.coverFlow_eq_tsum x i ht,
    ← (TimeTaylor.coefficient_series_summable x i ht).sum_add_tsum_nat_add 1]
  simp only [Finset.sum_range_one, TimeTaylor.coefficient_zero, pow_zero, mul_one]
  congr 1
  rw [average, ← tsum_mul_left]
  apply tsum_congr
  intro n
  simp only [pow_succ]
  ring

theorem average_analyticAt {t : ℝ} (ht : |t| < 1 / 8) (x : Space) (i : Fin 3) :
    AnalyticAt ℝ (average i) (t, x) := by
  apply (average_hasFPowerSeries x i).analyticAt_of_mem
  have h : ENNReal.ofReal |t| < ENNReal.ofReal (1 / 8) :=
    (ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mpr ht
  simpa [Metric.mem_eball, edist_dist, Prod.dist_eq, Real.dist_eq, abs_nonneg] using h

end JointTaylor

/-- Joint analyticity near zero physical time, uniformly in the real initial state. -/
theorem coverFlow_coordinate_analyticAt_joint_small {t : ℝ} (ht : |t| < 1 / 8)
    (x : Space) (i : Fin 3) :
    AnalyticAt ℝ (fun z : ℝ × Space => coverFlow z.1 z.2 i) (t, x) := by
  have hproj : AnalyticAt ℝ (fun z : ℝ × Space => z.2 i) (t, x) := by
    have hi : AnalyticAt ℝ (fun y : Space => y i) x :=
      (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).analyticAt x
    exact AnalyticAt.comp (f := fun z : ℝ × Space => z.2)
      (g := fun y : Space => y i) hi analyticAt_snd
  have h := hproj.add (analyticAt_fst.mul (JointTaylor.average_analyticAt ht x i))
  apply h.congr
  have hn : ∀ᶠ z : ℝ × Space in 𝓝 (t, x), |z.1| < 1 / 8 :=
    (isOpen_lt (continuous_abs.comp continuous_fst) continuous_const).mem_nhds ht
  filter_upwards [hn] with z hz
  exact (JointTaylor.coverFlow_eq_average z.2 i (by linarith : |z.1| < 1 / 2)).symm

theorem coverFlow_analyticAt_joint_small {t : ℝ} (ht : |t| < 1 / 8) (x : Space) :
    AnalyticAt ℝ (fun z : ℝ × Space => coverFlow z.1 z.2) (t, x) :=
  AnalyticAt.pi (fun i => coverFlow_coordinate_analyticAt_joint_small ht x i)

theorem coverFlow_analyticAt_spatial_small {t : ℝ} (ht : |t| < 1 / 8) (x : Space) :
    AnalyticAt ℝ (coverFlow t) x :=
  (coverFlow_analyticAt_joint_small ht x).comp (analyticAt_const.prod analyticAt_id)

/-- Analytic spatial dependence for every positive or negative physical time. -/
theorem coverFlow_analyticAt_spatial (t : ℝ) (x : Space) :
    AnalyticAt ℝ (coverFlow t) x := by
  obtain ⟨n, hn⟩ := exists_nat_gt (8 * |t|)
  have hnpos : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
  have hsmall : |t / n| < 1 / 8 := by
    rw [abs_div, abs_of_pos hnpos, div_lt_iff₀ hnpos]
    linarith
  have hd (k : ℕ) (y : Space) :
      AnalyticAt ℝ (coverFlow ((k : ℝ) * (t / n))) y := by
    induction k generalizing y with
    | zero => simpa using (analyticAt_id : AnalyticAt ℝ (id : Space → Space) y)
    | succ k ih =>
      have he : ((k + 1 : ℕ) : ℝ) * (t / n) = t / n + (k : ℝ) * (t / n) := by
        push_cast
        ring
      rw [he]
      change AnalyticAt ℝ (fun z => coverFlow (t / n + (k : ℝ) * (t / n)) z) y
      simp_rw [Flow.map_add]
      exact (coverFlow_analyticAt_spatial_small hsmall _).comp (ih y)
  simpa only [mul_div_cancel₀ t hnpos.ne'] using hd n x

/-- The actual complete ABC flow is jointly real analytic in time and initial state. -/
theorem coverFlow_analyticAt_joint (t : ℝ) (x : Space) :
    AnalyticAt ℝ (fun z : ℝ × Space => coverFlow z.1 z.2) (t, x) := by
  have hfirst : AnalyticAt ℝ (fun z : ℝ × Space => z.1 - t) (t, x) :=
    analyticAt_fst.sub analyticAt_const
  have hsecond : AnalyticAt ℝ (fun z : ℝ × Space => coverFlow t z.2) (t, x) :=
    (coverFlow_analyticAt_spatial t x).comp analyticAt_snd
  have hzero := coverFlow_analyticAt_joint_small
    (by norm_num : |(0 : ℝ)| < 1 / 8) (coverFlow t x)
  have h := hzero.comp_of_eq (hfirst.prod hsecond) (by simp)
  simpa only [Function.comp_def, ← Flow.map_add, sub_add_cancel] using h

theorem coverFlow_analyticOnNhd_joint :
    AnalyticOnNhd ℝ (fun z : ℝ × Space => coverFlow z.1 z.2) Set.univ :=
  fun z _ => coverFlow_analyticAt_joint z.1 z.2

end ABCFlow

