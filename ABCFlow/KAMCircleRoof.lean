/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCircleReturnData
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-! The literal physical-time roof on each retained circle, in radians.
The mean is the actual normalized real integral, not a selected constant. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem circle_roof_trace_analytic
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    AnalyticAt ℝ (fun v : ℝ => N.time (C.sectionCircle L (Circle.exp v))) u := by
  have he : AnalyticAt ℝ (L.physicalExtension ρ) (u : ℂ) :=
    (L.physical_extension_analytic ρ (u : ℂ) (L.real_angle_mem u)).restrictScalars
  have hp := he.fun_comp (Complex.ofRealCLM.analyticAt u)
  have hid : (fun v : ℝ => L.physicalExtension ρ (v : ℂ))=L.physicalParam ρ := by
    funext v
    rw [L.physical_extension_trace,L.physical_circle_exp]
  change AnalyticAt ℝ (fun v : ℝ => L.physicalExtension ρ (v : ℂ)) u at hp
  rw [hid] at hp
  have ha := (C.section_return_event (C.physical_param_mem L hL u)).1.fun_comp hp
  simpa only [C.section_circle_exp L, sectionParam] using ha

theorem circle_roof_trace_periodic :
    Function.Periodic (fun u : ℝ => N.time (C.sectionCircle L (Circle.exp u)))
      (2*Real.pi) := by
  intro u
  exact congrArg (fun w => N.time (C.sectionCircle L w)) (Circle.exp_add_two_pi u)

def circleRoofMean : ℝ :=
  (2*Real.pi)⁻¹ * ∫ u in (0 : ℝ)..(2*Real.pi), N.time (C.sectionCircle L (Circle.exp u))

theorem circle_roof_trace_integrable
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) :
    IntervalIntegrable (fun u : ℝ => N.time (C.sectionCircle L (Circle.exp u)))
      volume 0 (2*Real.pi) :=
  (continuous_iff_continuousAt.mpr
    (fun u => (C.circle_roof_trace_analytic L hL u).continuousAt)).intervalIntegrable _ _

theorem circle_roof_mean_pos (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) : 0 < C.circleRoofMean L := by
  have hperiod : 0 < 2*Real.pi := mul_pos (by norm_num) Real.pi_pos
  have hi : 0 < ∫ u in (0 : ℝ)..(2*Real.pi), N.time (C.sectionCircle L (Circle.exp u)) :=
    intervalIntegral.intervalIntegral_pos_of_pos_on (C.circle_roof_trace_integrable L hL)
      (fun u _ => (C.circleReturnData L R hρ hL hR).roof_pos (Circle.exp u)) hperiod
  exact mul_pos (inv_pos.mpr hperiod) hi

end ABCFlow.KAM.NormalFormChartNeighborhood

