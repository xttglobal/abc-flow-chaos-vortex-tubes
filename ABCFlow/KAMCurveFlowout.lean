/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticCurveFlowout
import ABCFlow.KAMFirstReturnFamilies

/-! Analytic rank-two parametrizations of the literal physical KAM flow tori. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM

theorem physical_normal_ne_zero_of_density_pos (c : Core) (u : Plane)
    (hu : 0 < density c u) : normal c (field (Real.pi • chart c u)) ≠ 0 := by
  intro hz
  have hs : normal c (scaledField (chart c u))=0 := by
    simp only [scaledField,map_smul,hz,smul_zero]
  rw [density_eq_normal,hs,mul_zero] at hu
  exact (lt_irrefl 0) hu

namespace NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

def coverSectionParam (u : ℝ) : Space := Real.pi • chart c (C.sectionParam L u)

theorem cover_section_param_analytic (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    AnalyticAt ℝ (C.coverSectionParam L) u :=
  ((chart_analyticAt c _).fun_comp (C.section_param_analytic L hL u)).const_smul (c := Real.pi)

theorem cover_section_normal (u : ℝ) : normal c (C.coverSectionParam L u)=Real.pi*level c := by
  simp only [coverSectionParam,map_smul,normal_chart,smul_eq_mul]

theorem cover_section_param_deriv_ne (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) (u : ℝ) :
    deriv (C.coverSectionParam L) u ≠ 0 := by
  let Q : Space → Plane := fun x => coordinates c (Real.pi⁻¹ • x)
  have hQa : AnalyticAt ℝ Q (C.coverSectionParam L u) :=
    (coordinates_analyticAt c _).fun_comp
      ((analyticAt_id : AnalyticAt ℝ (fun x : Space => x) (C.coverSectionParam L u)).const_smul
        (c := Real.pi⁻¹))
  have hid : (fun v => Q (C.coverSectionParam L v))=C.sectionParam L := by
    funext v
    simp [Q,coverSectionParam,smul_smul,Real.pi_ne_zero]
  have hd := hQa.differentiableAt.hasFDerivAt.comp_hasDerivAt u
    (C.cover_section_param_analytic L hL u).differentiableAt.hasDerivAt
  change HasDerivAt (fun v => Q (C.coverSectionParam L v)) _ u at hd
  rw [hid] at hd
  have he := hd.unique (C.section_param_analytic L hL u).differentiableAt.hasDerivAt
  intro hz
  rw [hz,map_zero] at he
  exact C.section_param_deriv_ne L hρ hL u he.symm

theorem cover_flowout_analytic (hL : range (L.physicalCircle ρ) ⊆ C.domain) (p : ℝ × ℝ) :
    AnalyticAt ℝ (curveFlowout (C.coverSectionParam L)) p :=
  curveFlowout_analyticAt _ p.1 p.2 (C.cover_section_param_analytic L hL p.2)

theorem cover_flowout_fderiv_injective (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain) (p : ℝ × ℝ)
    (hp : 0 < density c (C.sectionParam L p.2)) :
    Function.Injective (fderiv ℝ (curveFlowout (C.coverSectionParam L)) p) := by
  have hj := (C.cover_section_param_analytic L hL p.2).differentiableAt.hasDerivAt
  have hn : normal c (deriv (C.coverSectionParam L) p.2)=0 :=
    curve_normal_tangent _ _ p.2 _ hj
      (Eventually.of_forall (fun v => by rw [C.cover_section_normal L v,C.cover_section_normal L p.2]))
  exact curveFlowout_fderiv_injective _ (normal c) p.1 p.2 _ hj
    (C.cover_section_param_deriv_ne L hρ hL p.2) hn
    (physical_normal_ne_zero_of_density_pos c _ hp)

theorem cover_flowout_mem_tube (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) (p : ℝ × ℝ) :
    project (curveFlowout (C.coverSectionParam L) p) ∈
      (C.circleReturnData L R hρ hL hR).flowTube := by
  let D := C.circleReturnData L R hρ hL hR
  have hw : D.point (Circle.exp p.2) ∈ D.flowTube := by
    refine ⟨⟨(Circle.exp p.2,0),le_rfl,(D.roof_pos _).le⟩,?_⟩
    exact Flow.map_zero_apply torusFlow _
  have h := D.flowTube_invariant p.1 hw
  change torusFlow p.1 (physicalSection c (C.sectionCircle L (Circle.exp p.2))) ∈ D.flowTube at h
  rw [C.section_circle_exp L p.2] at h
  simpa only [curveFlowout,coverSectionParam,physicalSection,torusFlow_project] using h

end NormalFormChartNeighborhood
end ABCFlow.KAM

