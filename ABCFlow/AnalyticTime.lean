/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpatialFlow
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Constructions

/-!
Real-analytic dependence on physical time for the actual ABC flow.
The expansion is identified with the already-constructed ODE solution, with
an explicit common time radius. This does not prove joint analyticity in
time and initial state or analyticity of the event time.
-/
set_option autoImplicit false
namespace ABCFlow
open Filter
open scoped Topology NNReal ENNReal ContDiff

namespace TimeTaylor

/-- Existing coefficient regularity includes the analytic order `ω`, rather
than merely every finite differentiability order. -/
theorem coefficient_analyticAt (n : ℕ) (i : Fin 3) (x : Space) :
    AnalyticAt ℝ (fun y => coefficient n y i) x :=
  (position_coefficient_contDiff n i ω).contDiffAt.analyticAt

noncomputable def timeSeries (x : Space) (i : Fin 3) :
    FormalMultilinearSeries ℝ ℝ ℝ :=
  FormalMultilinearSeries.ofScalars ℝ (fun n => coefficient n x i)

theorem timeSeries_radius (x : Space) (i : Fin 3) :
    (1 / 4 : ℝ≥0∞) ≤ (timeSeries x i).radius := by
  have hs : Summable (fun n => ‖coefficient n x i * (1 / 4 : ℝ) ^ n‖) := by
    apply (summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).of_norm_bounded_eventually_nat
    filter_upwards [eventually_ge_atTop 1] with n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    simpa only [norm_norm, Nat.succ_eq_add_one,
      abs_of_pos (by norm_num : (0 : ℝ) < 1 / 4),
      show (2 : ℝ) * (1 / 4) = 1 / 2 by norm_num] using
      coefficient_term_norm_le k x i (1 / 4)
  have h := (timeSeries x i).le_radius_of_summable_norm (r := (1 / 4 : ℝ≥0))
    (by simpa [timeSeries, FormalMultilinearSeries.ofScalars_norm,
      norm_mul, norm_pow] using hs)
  simpa using h

/-- A uniform time radius, at every real center time and every initial state. -/
theorem coverFlow_hasFPowerSeries_time (x : Space) (i : Fin 3) (t : ℝ) :
    HasFPowerSeriesOnBall (fun s => coverFlow s x i)
      (timeSeries (coverFlow t x) i) t (1 / 4 : ℝ≥0∞) := by
  refine ⟨timeSeries_radius _ _, by norm_num, ?_⟩
  intro y hy
  have hy' : |y| < 1 / 4 := by
    have h : ENNReal.ofReal |y| < ENNReal.ofReal (1 / 4) := by
      simpa [Metric.mem_eball, edist_dist, Real.dist_eq, sub_zero] using hy
    exact (ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mp h
  have hsmall : |y| < 1 / 2 := by linarith
  have h := (coefficient_series_summable (coverFlow t x) i hsmall).hasSum
  rw [← coverFlow_eq_tsum _ _ hsmall] at h
  simpa [timeSeries, FormalMultilinearSeries.ofScalars_apply_eq,
    smul_eq_mul, mul_comm, ← Flow.map_add, add_comm t y] using h

end TimeTaylor

theorem coverFlow_coordinate_analyticAt_time (x : Space) (i : Fin 3) (t : ℝ) :
    AnalyticAt ℝ (fun s => coverFlow s x i) t :=
  ⟨TimeTaylor.timeSeries (coverFlow t x) i,
    ⟨1 / 4, TimeTaylor.coverFlow_hasFPowerSeries_time x i t⟩⟩

theorem coverFlow_analyticAt_time (x : Space) (t : ℝ) :
    AnalyticAt ℝ (fun s => coverFlow s x) t :=
  AnalyticAt.pi (fun i => coverFlow_coordinate_analyticAt_time x i t)

end ABCFlow

