/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RealComplexMultilinear
import Mathlib.Analysis.Analytic.ChangeOrigin

/-! An actual complex analytic extension of a real planar power series.
The explicit radius loss is at most a factor of two on each inner radius. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal ENNReal

namespace ABCFlow.RealComplexMultilinear

def complexifySeries (p : FormalMultilinearSeries ℝ ℂ ℂ) :
    FormalMultilinearSeries ℂ (ℂ × ℂ) ℂ := fun n => complexifyCoefficient (p n)

theorem complexifySeries_norm_le (p : FormalMultilinearSeries ℝ ℂ ℂ) (n : ℕ) :
    ‖complexifySeries p n‖ ≤ (2 : ℝ)^n*‖p n‖ :=
  complexifyCoefficient_norm_le (p n)

theorem complexifySeries_realSlice (p : FormalMultilinearSeries ℝ ℂ ℂ) (w : ℂ) :
    (complexifySeries p).sum (realSlice w)=p.sum w := by
  unfold FormalMultilinearSeries.sum
  apply tsum_congr
  intro n
  exact complexifyCoefficient_realSlice (p n) (fun _ => w)

theorem complex_radius_lower_of_coefficient_bound (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (q : FormalMultilinearSeries ℂ (ℂ × ℂ) ℂ)
    (hqp : ∀ n, ‖q n‖ ≤ (2 : ℝ)^n*‖p n‖)
    {r : ℝ≥0} (hr : (r : ℝ≥0∞) < p.radius) :
    ((r/2 : ℝ≥0) : ℝ≥0∞) ≤ q.radius := by
  obtain ⟨B,_,hB⟩ := p.norm_mul_pow_le_of_lt_radius hr
  apply q.le_radius_of_bound B
  intro n
  simp only [NNReal.coe_div, NNReal.coe_ofNat]
  calc
    ‖q n‖ * ((r : ℝ)/2)^n ≤
        ((2 : ℝ)^n*‖p n‖) * ((r : ℝ)/2)^n :=
      mul_le_mul_of_nonneg_right (hqp n) (by positivity)
    _ = ‖p n‖ * ((2 : ℝ)*((r : ℝ)/2))^n := by rw [mul_pow]; ring
    _ = ‖p n‖ * (r : ℝ)^n := by congr 2 <;> ring
    _ ≤ B := hB n

theorem complex_radius_pos_of_coefficient_bound (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (q : FormalMultilinearSeries ℂ (ℂ × ℂ) ℂ)
    (hqp : ∀ n, ‖q n‖ ≤ (2 : ℝ)^n*‖p n‖)
    (hp : 0 < p.radius) : 0 < q.radius := by
  obtain ⟨r,hr0,hr⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hp
  have hrpos : 0 < r := ENNReal.coe_pos.mp hr0
  have hhalf : (0 : ℝ≥0∞) < ((r/2 : ℝ≥0) : ℝ≥0∞) := by
    exact ENNReal.coe_pos.mpr (div_pos hrpos (by positivity))
  exact hhalf.trans_le (complex_radius_lower_of_coefficient_bound p q hqp hr)

theorem complexifySeries_radius_lower (p : FormalMultilinearSeries ℝ ℂ ℂ)
    {r : ℝ≥0} (hr : (r : ℝ≥0∞) < p.radius) :
    ((r/2 : ℝ≥0) : ℝ≥0∞) ≤ (complexifySeries p).radius :=
  complex_radius_lower_of_coefficient_bound p (complexifySeries p)
    (complexifySeries_norm_le p) hr

theorem complexifySeries_radius_pos (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (hp : 0 < p.radius) : 0 < (complexifySeries p).radius :=
  complex_radius_pos_of_coefficient_bound p (complexifySeries p)
    (complexifySeries_norm_le p) hp

theorem complexifySeries_hasFPowerSeriesOnBall (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (hp : 0 < p.radius) :
    HasFPowerSeriesOnBall (complexifySeries p).sum (complexifySeries p) 0
      (complexifySeries p).radius :=
  (complexifySeries p).hasFPowerSeriesOnBall (complexifySeries_radius_pos p hp)

theorem complexifySeries_analyticOnNhd (p : FormalMultilinearSeries ℝ ℂ ℂ) :
    AnalyticOnNhd ℂ (complexifySeries p).sum
      (Metric.eball 0 (complexifySeries p).radius) :=
  (complexifySeries p).analyticOnNhd

end ABCFlow.RealComplexMultilinear

