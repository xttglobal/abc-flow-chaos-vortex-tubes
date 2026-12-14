/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMConjugacyChartGerms
import ABCFlow.KAMCircleRoofData
import ABCFlow.AnalyticPatchTransition

/-! Analytic physical-time conjugacy in explicit covering surface and
product-angle atlases, retaining one roof packet and its exact homeomorphism. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
variable (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
variable (hL : range (L.physicalCircle ρ) ⊆ C.domain)
variable (hR : range (C.sectionCircle L) ⊆ R.domain)
variable (Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω)

structure PhysicalTimeAnalyticPatch (p : ℝ × ℝ) where
  physical : ProjectedAnalyticPatch (curveFlowout (C.coverSectionParam L))
    (C.circleReturnData L R hρ hL hR).flowTube p
  origin : ℝ × ℝ
  target_source : Q.parameterCoordinates p ∈ (angleChart origin).source
  analytic_forward : AnalyticAt ℝ Q.parameterCoordinates p
  analytic_inverse : AnalyticAt ℝ Q.inverseParameterCoordinates (Q.parameterCoordinates p)
  forward : ∀ᶠ x in 𝓝 p, x ∈ physical.source ∧
    Q.parameterCoordinates x ∈ (angleChart origin).source ∧
    (angleChart origin).symm (Q.tubeCoordinates
      ⟨project (curveFlowout (C.coverSectionParam L) x),
       C.cover_flowout_mem_tube L R hρ hL hR x⟩)=Q.parameterCoordinates x
  inverse : ∀ᶠ q in 𝓝 (Q.parameterCoordinates p),
    q ∈ (angleChart origin).source ∧ Q.inverseParameterCoordinates q ∈ physical.source ∧
    C.conjugacyInverseCover L R hρ hL hR Q q ∈ physical.sheet ∧
    project (C.conjugacyInverseCover L R hρ hL hR Q q)=
      (Q.tubeCoordinates.symm (angleChart origin q) : Torus) ∧
    physical.inverse (C.conjugacyInverseCover L R hρ hL hR Q q)=Q.inverseParameterCoordinates q ∧
    ∀ x ∈ physical.source, project (curveFlowout (C.coverSectionParam L) x)=
      (Q.tubeCoordinates.symm (angleChart origin q) : Torus) →
        x=Q.inverseParameterCoordinates q
  target_transitions : ∀ b q : ℝ × ℝ, angleChart origin q ∈ (angleChart b).target →
    AnalyticAt ℝ (fun x => (angleChart b).symm (angleChart origin x)) q

theorem physical_time_analytic_patch
    (ha : ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u)
    (p : ℝ × ℝ) (hp : 0 < density c (C.sectionParam L p.2)) :
    Nonempty (C.PhysicalTimeAnalyticPatch L R hρ hL hR Q p) := by
  obtain ⟨P⟩ := C.projected_patch L R hρ hL hR p hp
  let a : ℝ × ℝ := ((Q.parameterCoordinates p).1-Real.pi,(Q.parameterCoordinates p).2-1/2)
  have hmem : Q.parameterCoordinates p ∈ (angleChart a).source :=
    angleChart_center_mem (Q.parameterCoordinates p)
  exact ⟨{
    physical := P
    origin := a
    target_source := hmem
    analytic_forward := Q.parameterCoordinates_analytic ha p
    analytic_inverse := Q.inverseParameterCoordinates_analytic ha (Q.parameterCoordinates p)
    forward := C.conjugacy_forward_chart_germ L R hρ hL hR Q ha P a hmem
    inverse := C.conjugacy_inverse_chart_germ L R hρ hL hR Q ha P a hmem
    target_transitions := fun b q ht => angleChart_transition_analytic a b q ht }⟩

theorem exists_analytic_physical_time_conjugacy
    (hc : C.HasPositiveRoofCohomology L)
    (hpos : ∀ u : ℝ, 0 < density c (C.sectionParam L u)) :
    ∃ Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω,
      Q.mean=C.circleRoofMean L ∧
      (∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u) ∧
      (∀ p : ℝ × ℝ, Nonempty (C.PhysicalTimeAnalyticPatch L R hρ hL hR Q p)) ∧
      (∀ y : (C.circleReturnData L R hρ hL hR).flowTube,
        ∃ p : ℝ × ℝ, project (curveFlowout (C.coverSectionParam L) p)=y.val) ∧
      ∀ (t : ℝ) (x : (C.circleReturnData L R hρ hL hR).flowTube),
        Q.tubeCoordinates ((C.circleReturnData L R hρ hL hR).tubeFlow t x)=
          ((Q.tubeCoordinates x).1*Circle.exp (ω*(t/C.circleRoofMean L)),
           (Q.tubeCoordinates x).2+(t/C.circleRoofMean L : ℝ)) := by
  obtain ⟨Q,hm,ha⟩ := C.exists_circle_roof_data L R hρ hL hR hc
  refine ⟨Q,hm,ha,(fun p => C.physical_time_analytic_patch L R hρ hL hR Q ha p (hpos p.2)),?_,?_⟩
  · intro y
    obtain ⟨p,hp,_⟩ := C.projected_patches_cover L R hρ hL hR hpos y.val y.property
    exact ⟨p,hp⟩
  · intro t x
    rw [Q.tube_equivariance,Q.linearFlow_apply,hm]

end ABCFlow.KAM.NormalFormChartNeighborhood

