/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCircleRoof
import ABCFlow.KAMSectionGermRegularity

/-! Bounds for the literal roof mean and restriction around the same core.
No bound on an independently recorded full numerical box is asserted. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}

theorem circle_roof_mean_bounds
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) {lo hi : ℝ}
    (hb : ∀ w : Circle, N.time (C.sectionCircle L w) ∈ Icc lo hi) :
    C.circleRoofMean L ∈ Icc lo hi := by
  have hp : 0 < 2*Real.pi := mul_pos (by norm_num) Real.pi_pos
  have hlow := intervalIntegral.integral_mono_on hp.le intervalIntegrable_const
    (C.circle_roof_trace_integrable L hL) (fun u _ => (hb (Circle.exp u)).1)
  have hupp := intervalIntegral.integral_mono_on hp.le
    (C.circle_roof_trace_integrable L hL) intervalIntegrable_const
    (fun u _ => (hb (Circle.exp u)).2)
  constructor
  · have h := mul_le_mul_of_nonneg_left hlow (inv_pos.mpr hp).le
    simpa only [circleRoofMean, intervalIntegral.integral_const, sub_zero, smul_eq_mul,
      ← mul_assoc, inv_mul_cancel₀ hp.ne', one_mul] using h
  · have h := mul_le_mul_of_nonneg_left hupp (inv_pos.mpr hp).le
    simpa only [circleRoofMean, intervalIntegral.integral_const, sub_zero, smul_eq_mul,
      ← mul_assoc, inv_mul_cancel₀ hp.ne', one_mul] using h

theorem circle_roof_mean_bounds_of_domain
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) {lo hi : ℝ}
    (hb : ∀ w ∈ C.domain, N.time (N.normalFormSectionChart z H w) ∈ Icc lo hi) :
    C.circleRoofMean L ∈ Icc lo hi := by
  exact C.circle_roof_mean_bounds L hL
    (fun w => hb (L.physicalCircle ρ w) (hL ⟨w,rfl⟩))

theorem exists_restrict_roof_bounds {lo hi : ℝ} (hlo : lo < T) (hhi : T < hi) :
    ∃ C' : NormalFormChartNeighborhood N z H I K,
      C'.domain ⊆ C.domain ∧
      ∀ w ∈ C'.domain, N.time (N.normalFormSectionChart z H w) ∈ Ioo lo hi := by
  have hn : Ioo lo hi ∈ 𝓝 (N.time m) := by
    rw [N.time_at_core]
    exact Ioo_mem_nhds hlo hhi
  exact C.exists_restrict_neighborhood
    (N.time_analytic_at_core.continuousAt.eventually_mem hn)

end ABCFlow.KAM.NormalFormChartNeighborhood

