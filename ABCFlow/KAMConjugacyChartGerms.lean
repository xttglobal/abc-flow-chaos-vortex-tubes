/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMConjugacyCoverLift
import ABCFlow.TorusAngleCharts

/-! Both coordinate germs of the SAME physical-time homeomorphism in
full relative physical patches and the standard product-angle charts. -/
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
variable (ha : ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u)
variable {p : ℝ × ℝ}
variable (P : ProjectedAnalyticPatch (curveFlowout (C.coverSectionParam L))
  (C.circleReturnData L R hρ hL hR).flowTube p)

include ha in
theorem conjugacy_forward_chart_germ (a : ℝ × ℝ)
    (haSource : Q.parameterCoordinates p ∈ (angleChart a).source) :
    ∀ᶠ x in 𝓝 p, x ∈ P.source ∧ Q.parameterCoordinates x ∈ (angleChart a).source ∧
      (angleChart a).symm (Q.tubeCoordinates
        ⟨project (curveFlowout (C.coverSectionParam L) x),
         C.cover_flowout_mem_tube L R hρ hL hR x⟩)=Q.parameterCoordinates x := by
  have hn := (Q.parameterCoordinates_analytic ha p).continuousAt.eventually_mem
    ((angleChart a).open_source.mem_nhds haSource)
  filter_upwards [P.source_open.mem_nhds P.source_mem,hn] with x hx hxa
  refine ⟨hx,hxa,?_⟩
  rw [C.conjugacy_cover_diagram L R hρ hL hR Q,
    ← angleChart_apply a (Q.parameterCoordinates x)]
  exact (angleChart a).left_inv hxa

include ha in
theorem conjugacy_inverse_chart_germ (a : ℝ × ℝ)
    (haSource : Q.parameterCoordinates p ∈ (angleChart a).source) :
    ∀ᶠ q in 𝓝 (Q.parameterCoordinates p),
      q ∈ (angleChart a).source ∧ Q.inverseParameterCoordinates q ∈ P.source ∧
      C.conjugacyInverseCover L R hρ hL hR Q q ∈ P.sheet ∧
      project (C.conjugacyInverseCover L R hρ hL hR Q q)=
        (Q.tubeCoordinates.symm (angleChart a q) : Torus) ∧
      P.inverse (C.conjugacyInverseCover L R hρ hL hR Q q)=Q.inverseParameterCoordinates q ∧
      ∀ x ∈ P.source,
        project (curveFlowout (C.coverSectionParam L) x)=
          (Q.tubeCoordinates.symm (angleChart a q) : Torus) →
            x=Q.inverseParameterCoordinates q := by
  have hn : ∀ᶠ q in 𝓝 (Q.parameterCoordinates p), Q.inverseParameterCoordinates q ∈ P.source :=
    (Q.inverseParameterCoordinates_analytic ha (Q.parameterCoordinates p)).continuousAt.eventually_mem
      (by rw [Q.inverse_parameterCoordinates]; exact P.source_open.mem_nhds P.source_mem)
  filter_upwards [(angleChart a).open_source.mem_nhds haSource,hn] with q hq hqP
  have hproject : project (C.conjugacyInverseCover L R hρ hL hR Q q)=
      (Q.tubeCoordinates.symm (angleChart a q) : Torus) := by
    rw [angleChart_apply]
    exact C.conjugacyInverseCover_project L R hρ hL hR Q q
  refine ⟨hq,hqP,P.mapsTo hqP,hproject,P.left_inverse _ hqP,?_⟩
  intro x hx he
  have hsame : project (curveFlowout (C.coverSectionParam L) x)=
      project (curveFlowout (C.coverSectionParam L) (Q.inverseParameterCoordinates q)) :=
    he.trans hproject.symm
  exact congrArg Subtype.val (P.projected_embedding.injective
    (show (fun v : P.source => project (curveFlowout (C.coverSectionParam L) v)) ⟨x,hx⟩=
      (fun v : P.source => project (curveFlowout (C.coverSectionParam L) v))
        ⟨Q.inverseParameterCoordinates q,hqP⟩ from hsame))

include ha in
theorem conjugacy_forward_cover_analytic :
    AnalyticAt ℝ (fun y : Space => Q.parameterCoordinates (P.inverse y))
      (curveFlowout (C.coverSectionParam L) p) :=
  (Q.parameterCoordinates_analytic ha p).comp_of_eq
    (P.analytic_inverse _ P.sheet_mem) (P.left_inverse p P.source_mem)

theorem conjugacy_forward_cover_on_source (x : ℝ × ℝ) (hx : x ∈ P.source) :
    Q.parameterCoordinates (P.inverse (curveFlowout (C.coverSectionParam L) x))=
      Q.parameterCoordinates x := by rw [P.left_inverse x hx]

end ABCFlow.KAM.NormalFormChartNeighborhood

