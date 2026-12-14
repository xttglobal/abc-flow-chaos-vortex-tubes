/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProjectedAnalyticPatch
import ABCFlow.GenericFlowoutNeighborhood
import ABCFlow.KAMTransverseFamilies

/-! Actual relatively open analytic cover-coordinate patches of the same
physical KAM torus, retaining the original circle, chart, roof and flow time. -/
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

theorem circleFlowout_eq_projected (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) :
    (C.circleReturnData L R hρ hL hR).circleFlowout=
      project ∘ curveFlowout (C.coverSectionParam L) := by
  funext p
  change torusFlow p.1 (physicalSection c (C.sectionCircle L (Circle.exp p.2)))=_
  rw [C.section_circle_exp L p.2]
  simp only [Function.comp_apply,curveFlowout,coverSectionParam,physicalSection,torusFlow_project]

theorem projected_patch (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) (p : ℝ × ℝ)
    (hp : 0 < density c (C.sectionParam L p.2)) :
    Nonempty (ProjectedAnalyticPatch (curveFlowout (C.coverSectionParam L))
      (C.circleReturnData L R hρ hL hR).flowTube p) := by
  let D := C.circleReturnData L R hρ hL hR
  have he : D.circleFlowout=project ∘ curveFlowout (C.coverSectionParam L) :=
    C.circleFlowout_eq_projected L R hρ hL hR
  apply projected_analytic_patch_exists _ D.flowTube p
    (C.cover_flowout_analytic L hL p) (C.cover_flowout_fderiv_injective L hρ hL p hp)
  · rw [← he]
    exact D.circleFlowout_continuous
  · intro x
    simpa only [he,Function.comp_apply] using D.circleFlowout_mem x
  · intro O hO
    simpa only [he,Function.comp_apply] using D.circleFlowout_neighborhood p hO

theorem projected_patches_cover (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain)
    (hpos : ∀ u, 0 < density c (C.sectionParam L u))
    (y : Torus) (hy : y ∈ (C.circleReturnData L R hρ hL hR).flowTube) :
    ∃ p : ℝ × ℝ, project (curveFlowout (C.coverSectionParam L) p)=y ∧
      Nonempty (ProjectedAnalyticPatch (curveFlowout (C.coverSectionParam L))
        (C.circleReturnData L R hρ hL hR).flowTube p) := by
  let D := C.circleReturnData L R hρ hL hR
  obtain ⟨q,hq⟩ := hy
  obtain ⟨u,hu⟩ := Circle.exp_surjective q.val.1
  refine ⟨(q.val.2,u),?_,C.projected_patch L R hρ hL hR _ (hpos u)⟩
  have he := congrFun (C.circleFlowout_eq_projected L R hρ hL hR) (q.val.2,u)
  have he' : D.circleFlowout (q.val.2,u)=D.stripPoint q := by
    simp only [CompactReturnData.circleFlowout,CompactReturnData.stripPoint,hu]
  exact he.symm.trans (he'.trans hq)

variable {Ω : Set ℝ} (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem family_projected_patch (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S (R.domain ∩ {u | 0 < density c u})) (η : Ω) (p : ℝ × ℝ) :
    Nonempty (ProjectedAnalyticPatch (curveFlowout (C.coverSectionParam (S.data η)))
      (C.familyCircleReturnData S R hρ (FamilyGeometry.mono C S G inter_subset_left) η).flowTube p) :=
  C.projected_patch (S.data η) R hρ (C.family_circle_mem S G.physical_mem η)
    (by rintro x ⟨w,rfl⟩; exact (C.family_section_circle_mem S G η w).1) p
    (C.family_param_density_pos S G η p.2)

theorem uniform_projected_patches (R : LocalDiscReturnNeighborhood N)
    (hm : m ∈ fluxBox c) {α τ s : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G : C'.FamilyGeometry S' (R.domain ∩ {u | 0 < density c u}),
              ∀ (η : P.frequencies) (p : ℝ × ℝ),
                Nonempty (ProjectedAnalyticPatch (curveFlowout (C'.coverSectionParam (S'.data η)))
                  (C'.familyCircleReturnData S' R (pow_pos ht 2).ne'
                    (FamilyGeometry.mono C' S' G inter_subset_left) η).flowTube p) := by
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_transverse_families R hm D hs hτ hK
  refine ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G,_⟩ := hfamilies t ht htt0
  exact ⟨P,S',hlo,hup,G,fun η p => C'.family_projected_patch S' R (pow_pos ht 2).ne' G η p⟩

end ABCFlow.KAM.NormalFormChartNeighborhood
