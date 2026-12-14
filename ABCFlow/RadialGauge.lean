/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Topology.Order.Compact

/-! A continuous positive radial gauge from a continuous radius on Circle.
Direction at zero is arbitrary; the gauge itself vanishes continuously there. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set Filter NormedSpace
open scoped Topology

def direction (z : ℂ) : Circle := by
  classical
  exact if h : z=0 then 1 else
    ⟨NormedSpace.normalize z,mem_sphere_zero_iff_norm.mpr (norm_normalize h)⟩

theorem direction_coe {z : ℂ} (hz : z≠0) : (direction z : ℂ)=NormedSpace.normalize z := by
  simp [direction,hz]

theorem direction_circle (u : Circle) : direction (u : ℂ)=u := by
  apply Circle.ext
  rw [direction_coe u.coe_ne_zero,normalize_eq_self_of_norm_eq_one (Circle.norm_coe u)]

theorem norm_smul_direction (z : ℂ) : ‖z‖ • (direction z : ℂ)=z := by
  by_cases hz : z=0
  · simp [hz]
  · rw [direction_coe hz,norm_smul_normalize]

theorem direction_pos_smul {t : ℝ} (ht : 0<t) (z : ℂ) :
    direction (t • z)=direction z := by
  by_cases hz : z=0
  · simp [hz]
  · apply Circle.ext
    rw [direction_coe (smul_ne_zero ht.ne' hz),direction_coe hz,normalize_smul_of_pos ht]

def gauge (ρ : Circle → ℝ) (z : ℂ) : ℝ := ‖z‖ / ρ (direction z)

@[simp] theorem gauge_zero (ρ : Circle → ℝ) : gauge ρ 0=0 := by simp [gauge]

theorem gauge_nonneg {ρ : Circle → ℝ} (hp : ∀ u, 0<ρ u) (z : ℂ) :
    0≤gauge ρ z := div_nonneg (norm_nonneg z) (hp _).le

theorem gauge_smul {ρ : Circle → ℝ} {t : ℝ} (ht : 0≤t) (z : ℂ) :
    gauge ρ (t • z)=t*gauge ρ z := by
  rcases ht.eq_or_lt with h | h
  · subst t
    simp
  · rw [gauge,direction_pos_smul h,norm_smul,Real.norm_eq_abs,abs_of_pos h,gauge]
    ring

theorem radius_lower_bound {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    ∃ m>0, ∀ u, m≤ρ u := by
  obtain ⟨m,hm,hmu⟩ := isCompact_univ.exists_forall_le' hc.continuousOn (fun u _ => hp u)
  exact ⟨m,hm,fun u => hmu u (mem_univ u)⟩

theorem direction_continuousAt {z : ℂ} (hz : z≠0) : ContinuousAt direction z := by
  apply tendsto_subtype_rng.mpr
  change ContinuousAt (fun w => (direction w : ℂ)) z
  have he : (fun w : ℂ => (direction w : ℂ)) =ᶠ[𝓝 z] NormedSpace.normalize := by
    filter_upwards [eventually_ne_nhds hz] with w hw
    exact direction_coe hw
  apply (continuousAt_congr he).mpr
  exact (continuousAt_id.norm.inv₀ (norm_ne_zero_iff.mpr hz)).smul continuousAt_id

theorem gauge_continuous {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    Continuous (gauge ρ) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z=0
  · subst z
    rw [ContinuousAt,gauge_zero]
    obtain ⟨m,hm,hmu⟩ := radius_lower_bound hc hp
    have hbound (w : ℂ) : gauge ρ w≤‖w‖/m :=
      div_le_div_of_nonneg_left (norm_nonneg w) hm (hmu _)
    have ht : Tendsto (fun w : ℂ => ‖w‖/m) (𝓝 0) (𝓝 0) := by
      simpa [ContinuousAt] using (continuousAt_id.norm.div_const m : ContinuousAt (fun w : ℂ => ‖w‖/m) 0)
    exact squeeze_zero (gauge_nonneg hp) hbound ht
  · exact continuousAt_id.norm.div (hc.continuousAt.comp (direction_continuousAt hz)) (hp _).ne'

theorem gauge_radial_point {ρ : Circle → ℝ} (hp : ∀ u, 0<ρ u) (u : Circle) :
    gauge ρ (ρ u • (u : ℂ))=1 := by
  rw [gauge_smul (hp u).le,gauge,direction_circle,Circle.norm_coe]
  exact mul_one_div_cancel (hp u).ne'

end ABCFlow.RadialGeometry

