/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RealComplexTail

/-! Conjugate outputs at the real-coefficient level. Complexifying this real
series gives a holomorphic companion without claiming conjugation is complex
linear. No equal complex-tail bound constants are presumed. -/
set_option autoImplicit false
noncomputable section
open scoped BigOperators ENNReal

namespace ABCFlow.RealComplexMultilinear

def realConjugateSeries (p : FormalMultilinearSeries ℝ ℂ ℂ) :
    FormalMultilinearSeries ℝ ℂ ℂ :=
  Complex.conjLIE.toLinearIsometry.toContinuousLinearMap.compFormalMultilinearSeries p

theorem realConjugateSeries_apply (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (n : ℕ) (v : Fin n → ℂ) : realConjugateSeries p n v=star (p n v) := rfl

theorem realConjugateSeries_norm (p : FormalMultilinearSeries ℝ ℂ ℂ) (n : ℕ) :
    ‖realConjugateSeries p n‖=‖p n‖ :=
  Complex.conjLIE.toLinearIsometry.norm_compContinuousMultilinearMap (p n)

theorem realConjugateSeries_radius (p : FormalMultilinearSeries ℝ ℂ ℂ) :
    (realConjugateSeries p).radius=p.radius := by
  unfold FormalMultilinearSeries.radius
  simp only [realConjugateSeries_norm]

theorem realConjugateSeries_hasFPowerSeriesOnBall {p : FormalMultilinearSeries ℝ ℂ ℂ}
    {f : ℂ → ℂ} {r : ℝ≥0∞} (hp : HasFPowerSeriesOnBall f p 0 r) :
    HasFPowerSeriesOnBall (fun w => star (f w)) (realConjugateSeries p) 0 r :=
  Complex.conjLIE.toLinearIsometry.toContinuousLinearMap.comp_hasFPowerSeriesOnBall hp

theorem realConjugateSeries_partialSum (p : FormalMultilinearSeries ℝ ℂ ℂ)
    (N : ℕ) (w : ℂ) : (realConjugateSeries p).partialSum N w=star (p.partialSum N w) := by
  simp only [FormalMultilinearSeries.partialSum, realConjugateSeries_apply, star_sum]

theorem complexifyConjugateTail_realSlice (N : ℕ)
    {p : FormalMultilinearSeries ℝ ℂ ℂ} {f : ℂ → ℂ} {r : ℝ≥0∞}
    (hp : HasFPowerSeriesOnBall f p 0 r) {w : ℂ} (hw : w ∈ Metric.eball 0 r) :
    (complexifyTail N (realConjugateSeries p)).sum (realSlice w)=
      star (f w-p.partialSum N w) := by
  have hh := complexifyTail_realSlice N (realConjugateSeries_hasFPowerSeriesOnBall hp) hw
  simpa only [realConjugateSeries_partialSum, star_sub] using hh

end ABCFlow.RealComplexMultilinear

