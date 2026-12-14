/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftFilledDisc

/-! The actual radial filling is a closed disc, parametrized using the original
invariant-circle phase. The inverse follows from compactness and a proved
continuous bijection; no angular reparametrization is assumed. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.Moser.AnalyticInvariantLift
variable {K : ℂ → ℂ} {ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω F V)

def phaseDiscMap (ρ : ℝ) (z : ℂ) : ℂ :=
  ‖z‖ • L.physicalCircle ρ (RadialGeometry.direction z)

@[simp] theorem phase_disc_zero (ρ : ℝ) : L.phaseDiscMap ρ 0=0 := by
  simp [phaseDiscMap]

theorem phase_disc_boundary (ρ : ℝ) (w : Circle) :
    L.phaseDiscMap ρ (w : ℂ)=L.physicalCircle ρ w := by
  simp only [phaseDiscMap,Circle.norm_coe,RadialGeometry.direction_circle,one_smul]

theorem physical_circle_gauge {ρ : ℝ} (hρ : 0 < ρ) (w : Circle) :
    RadialGeometry.gauge (L.physicalRadius ρ) (L.physicalCircle ρ w)=1 := by
  have hw : L.physicalCircle ρ w ∈ range (L.physicalCircle ρ) := ⟨w,rfl⟩
  rw [L.physical_circle_graph ρ,RadialGeometry.graph_eq_level (L.physical_radius_pos hρ)] at hw
  exact hw

theorem phase_disc_gauge {ρ : ℝ} (hρ : 0 < ρ) (z : ℂ) :
    RadialGeometry.gauge (L.physicalRadius ρ) (L.phaseDiscMap ρ z)=‖z‖ := by
  rw [phaseDiscMap,RadialGeometry.gauge_smul (norm_nonneg z),L.physical_circle_gauge hρ,mul_one]

theorem phase_disc_continuous {ρ : ℝ} (hρ : 0 < ρ) : Continuous (L.phaseDiscMap ρ) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : z=0
  · subst z
    rw [ContinuousAt,L.phase_disc_zero]
    have hb (z : ℂ) : ‖L.phaseDiscMap ρ z‖ ≤ ‖z‖*(ρ*(L.center+L.displacement)) := by
      rw [phaseDiscMap,norm_smul,Real.norm_eq_abs,abs_of_nonneg (norm_nonneg z)]
      exact mul_le_mul_of_nonneg_left (L.physical_circle_annulus hρ.le _).2 (norm_nonneg z)
    have ht : Tendsto (fun z : ℂ => ‖z‖*(ρ*(L.center+L.displacement))) (𝓝 0) (𝓝 0) := by
      simpa [ContinuousAt] using
        (continuousAt_id.norm.mul_const (ρ*(L.center+L.displacement)) :
          ContinuousAt (fun z : ℂ => ‖z‖*(ρ*(L.center+L.displacement))) 0)
    exact squeeze_zero_norm hb ht
  · exact continuousAt_id.norm.smul
      ((L.physical_circle_continuous ρ).continuousAt.comp (RadialGeometry.direction_continuousAt hz))

theorem phase_disc_injective {ρ : ℝ} (hρ : 0 < ρ) :
    Function.Injective (L.phaseDiscMap ρ) := by
  intro x y he
  have hn : ‖x‖=‖y‖ := by
    simpa only [L.phase_disc_gauge hρ] using congrArg (RadialGeometry.gauge (L.physicalRadius ρ)) he
  by_cases hx : x=0
  · subst x
    exact (norm_eq_zero.mp (hn.symm.trans (norm_zero : ‖(0 : ℂ)‖=0))).symm
  · have hn0 : ‖x‖≠0 := norm_ne_zero_iff.mpr hx
    have hc : L.physicalCircle ρ (RadialGeometry.direction x)=
        L.physicalCircle ρ (RadialGeometry.direction y) := by
      change ‖x‖ • _=‖y‖ • _ at he
      rw [← hn] at he
      have h := congrArg (fun v : ℂ => ‖x‖⁻¹ • v) he
      simpa only [smul_smul,inv_mul_cancel₀ hn0,one_smul] using h
    have hd := L.physical_circle_injective hρ.ne' hc
    calc x = ‖x‖ • (RadialGeometry.direction x : ℂ) := (RadialGeometry.norm_smul_direction x).symm
         _ = ‖y‖ • (RadialGeometry.direction y : ℂ) := by rw [hn,hd]
         _ = y := RadialGeometry.norm_smul_direction y

theorem phase_disc_mem {ρ : ℝ} (hρ : 0 < ρ) {z : ℂ}
    (hz : z ∈ Metric.closedBall (0 : ℂ) 1) : L.phaseDiscMap ρ z ∈ L.physicalClosedDisc ρ := by
  change L.phaseDiscMap ρ z ∈ closure (RadialGeometry.disk (L.physicalRadius ρ))
  rw [RadialGeometry.disk_closure (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)]
  change RadialGeometry.gauge (L.physicalRadius ρ) (L.phaseDiscMap ρ z) ≤ 1
  rw [L.phase_disc_gauge hρ]
  simpa only [Metric.mem_closedBall,dist_zero_right] using hz

theorem phase_disc_surjOn {ρ : ℝ} (hρ : 0 < ρ) :
    SurjOn (L.phaseDiscMap ρ) (Metric.closedBall (0 : ℂ) 1) (L.physicalClosedDisc ρ) := by
  intro y hy
  by_cases hy0 : y=0
  · subst y
    exact ⟨0,by simp,L.phase_disc_zero ρ⟩
  · let a := RadialGeometry.gauge (L.physicalRadius ρ) y
    have ha : 0<a := div_pos (norm_pos_iff.mpr hy0) (L.physical_radius_pos hρ _)
    have ha1 : a≤1 := by
      change y ∈ closure (RadialGeometry.disk (L.physicalRadius ρ)) at hy
      rw [RadialGeometry.disk_closure (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)] at hy
      exact hy
    have hg : L.physicalRadius ρ (RadialGeometry.direction y) • (RadialGeometry.direction y : ℂ) ∈
        range (L.physicalCircle ρ) := by
      rw [L.physical_circle_graph ρ]
      exact ⟨RadialGeometry.direction y,rfl⟩
    obtain ⟨w,hw⟩ := hg
    have hn : ‖a • (w : ℂ)‖=a := by
      rw [norm_smul,Real.norm_eq_abs,abs_of_pos ha,Circle.norm_coe,mul_one]
    refine ⟨a • (w : ℂ),?_,?_⟩
    · simpa only [Metric.mem_closedBall,dist_zero_right,hn] using ha1
    · rw [phaseDiscMap,hn,RadialGeometry.direction_pos_smul ha,RadialGeometry.direction_circle,hw,smul_smul]
      exact RadialGeometry.gauge_reconstruction (L.physical_radius_pos hρ) y

def phaseDiscToFilling {ρ : ℝ} (hρ : 0 < ρ) :
    Metric.closedBall (0 : ℂ) 1 → L.physicalClosedDisc ρ :=
  fun z => ⟨L.phaseDiscMap ρ z,L.phase_disc_mem hρ z.property⟩

theorem phase_disc_to_filling_continuous {ρ : ℝ} (hρ : 0 < ρ) :
    Continuous (L.phaseDiscToFilling hρ) :=
  ((L.phase_disc_continuous hρ).comp continuous_subtype_val).subtype_mk _

theorem phase_disc_to_filling_bijective {ρ : ℝ} (hρ : 0 < ρ) :
    Function.Bijective (L.phaseDiscToFilling hρ) := by
  constructor
  · intro x y he
    exact Subtype.ext (L.phase_disc_injective hρ (congrArg Subtype.val he))
  · intro y
    obtain ⟨x,hx,he⟩ := L.phase_disc_surjOn hρ y.property
    exact ⟨⟨x,hx⟩,Subtype.ext he⟩

def phaseDiscHomeomorph {ρ : ℝ} (hρ : 0 < ρ) :
    Metric.closedBall (0 : ℂ) 1 ≃ₜ L.physicalClosedDisc ρ :=
  (Equiv.ofBijective (L.phaseDiscToFilling hρ) (L.phase_disc_to_filling_bijective hρ)).toHomeomorphOfContinuousClosed
    (L.phase_disc_to_filling_continuous hρ) (L.phase_disc_to_filling_continuous hρ).isClosedMap

theorem phase_disc_homeomorph_zero {ρ : ℝ} (hρ : 0 < ρ) :
    ((L.phaseDiscHomeomorph hρ ⟨0,by simp⟩) : ℂ)=0 := L.phase_disc_zero ρ

theorem phase_disc_homeomorph_boundary {ρ : ℝ} (hρ : 0 < ρ) (w : Circle) :
    ((L.phaseDiscHomeomorph hρ ⟨(w : ℂ),by simp [Metric.mem_closedBall,Circle.norm_coe]⟩) : ℂ)=
      L.physicalCircle ρ w := L.phase_disc_boundary ρ w

end ABCFlow.Moser.AnalyticInvariantLift
