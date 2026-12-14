/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticAffineRemainder
import ABCFlow.MoserParameterCorrection

/-! Affine approximation of the actual angular integral mean of the radial
perturbation. Analyticity and norm control follow from the original family. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological AffineRemainder

def radialMean (g : (ℂ × ℂ) → ℂ) (y : ℂ) : ℂ := mean (fun z => g (z,y))

def radialMeanAffine (g : (ℂ × ℂ) → ℂ) (c y : ℂ) : ℂ :=
  affinePart (radialMean g) c y

theorem radialMean_analytic {g : (ℂ × ℂ) → ℂ} {r K : ℝ} {P : Set ℂ}
    (hg : StripFamily g r K P) (hr : 0<r) (hP : IsOpen P) :
    AnalyticOnNhd ℂ (radialMean g) P :=
  actual_coefficient_parameter_analytic hr hP hg.regularity 0

theorem radialMean_affine_bounds {g : (ℂ × ℂ) → ℂ} {r K b R : ℝ}
    {P : Set ℂ} {c y : ℂ}
    (hg : StripFamily g r K P) (hr : 0<r) (hP : IsOpen P)
    (hb : 0≤b) (hbR : b<R) (hRP : Metric.closedBall c R⊆P)
    (hy : y∈Metric.closedBall c b) :
    ‖radialMeanAffine g c y‖≤K+(K/R)*b ∧
    ‖radialMean g y-radialMeanAffine g c y‖≤2*K*b^2/(R-b)^2 := by
  have hm := radialMean_analytic hg hr hP
  have hK (z : ℂ) (hz : z∈Metric.closedBall c R) : ‖radialMean g z‖≤K :=
    (hg.slice (hRP hz)).mean_bound hr
  exact ⟨affine_part_bound hb hbR hm hRP hK hy,
    affine_remainder_bound hb hbR hm hRP hK hy⟩

end ABCFlow.Moser

