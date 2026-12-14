/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMAnalyticPhysicalTime
import ABCFlow.KAMUniformPhysicalTime

/-! The same retained solid family has analytic physical-time conjugacies
in the explicit covering atlases. Original nonzero twist remains a premise. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}

def FamilyAnalyticPhysicalTime
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain) : Prop :=
  ∀ η : Ω,
    let hL := C.family_circle_mem S G.physical_mem η
    let hR : range (C.sectionCircle (S.data η)) ⊆ R.domain := by
      rintro p ⟨w,rfl⟩
      exact C.family_section_circle_mem S G η w
    ∃ Q : RotationRoofData (C.familyCircleReturnData S R hρ G η) (η : ℝ),
      Q.mean=C.circleRoofMean (S.data η) ∧
      (∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u) ∧
      (∀ p : ℝ × ℝ, Nonempty (C.PhysicalTimeAnalyticPatch (S.data η) R hρ hL hR Q p)) ∧
      (∀ y : (C.familyCircleReturnData S R hρ G η).flowTube,
        ∃ p : ℝ × ℝ, project (curveFlowout (C.coverSectionParam (S.data η)) p)=y.val) ∧
      ∀ (t : ℝ) (x : (C.familyCircleReturnData S R hρ G η).flowTube),
        Q.tubeCoordinates ((C.familyCircleReturnData S R hρ G η).tubeFlow t x)=
          ((Q.tubeCoordinates x).1*Circle.exp ((η : ℝ)*(t/C.circleRoofMean (S.data η))),
           (Q.tubeCoordinates x).2+(t/C.circleRoofMean (S.data η) : ℝ))

theorem family_analytic_physical_time
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain)
    (hc : ∀ η, C.HasPositiveRoofCohomology (S.data η))
    (hpositive : ∀ w ∈ C.domain, 0 < density c (N.normalFormSectionChart z H w)) :
    C.FamilyAnalyticPhysicalTime S R hρ G := by
  intro η
  apply C.exists_analytic_physical_time_conjugacy (S.data η) R hρ
    (C.family_circle_mem S G.physical_mem η)
    (by rintro p ⟨w,rfl⟩; exact C.family_section_circle_mem S G η w) (hc η)
  intro u
  exact hpositive _ (C.physical_param_mem (S.data η) (C.family_circle_mem S G.physical_mem η) u)

theorem uniform_analytic_physical_time_families (R : LocalDiscReturnNeighborhood N)
    (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
    (hm : m ∈ fluxBox c) (he0 : (0 : ℂ) ∈ e.source)
    {α τ s r : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      (∀ w ∈ C'.domain, 0 < density c (N.normalFormSectionChart z H w)) ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G' : C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r,
              C'.SolidFamilyGeometry S' R (pow_pos ht 2) e he hzero G' ∧
              (∀ η, C'.HasPositiveRoofCohomology (S'.data η)) ∧
              C'.FamilyPhysicalTimeLinearization S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
              C'.FamilyAnalyticPhysicalTime S' R (pow_pos ht 2).ne' G'.localized.geometry := by
  obtain ⟨C',hsub,hpos,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_physical_time_families R e he hzero hm he0 D hs hτ hK hr
  refine ⟨C',hsub,hpos,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G',Q,hcoh,hlinear⟩ := hfamilies t ht htt0
  exact ⟨P,S',hlo,hup,G',Q,hcoh,hlinear,C'.family_analytic_physical_time S' R
    (pow_pos ht 2).ne' G'.localized.geometry hcoh hpos⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

