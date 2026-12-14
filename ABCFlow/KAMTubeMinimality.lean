/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofMinimality
import ABCFlow.KAMUniformAnalyticTime

/-! Every forward physical orbit is dense in its original KAM tube.
The selected family supplies normalized irrationality; no new frequency gate. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}

theorem circle_tube_forward_dense
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain)
    (hc : C.HasPositiveRoofCohomology L) (hω : Irrational (ω/(2*Real.pi)))
    (x : (C.circleReturnData L R hρ hL hR).flowTube) :
    DenseRange (fun t : Ici (0 : ℝ) => (C.circleReturnData L R hρ hL hR).tubeFlow t.val x) := by
  obtain ⟨Q,_,_⟩ := C.exists_circle_roof_data L R hρ hL hR hc
  exact Q.tubeFlow_forward_dense hω x

variable {Ω : Set ℝ}

theorem family_tubes_forward_dense
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain)
    (hc : ∀ η, C.HasPositiveRoofCohomology (S.data η))
    (η : Ω) (x : (C.familyCircleReturnData S R hρ G η).flowTube) :
    DenseRange (fun t : Ici (0 : ℝ) => (C.familyCircleReturnData S R hρ G η).tubeFlow t.val x) :=
  C.circle_tube_forward_dense (S.data η) R hρ (C.family_circle_mem S G.physical_mem η)
    (by rintro p ⟨w,rfl⟩; exact C.family_section_circle_mem S G η w) (hc η) (S.irrational η) x

theorem uniform_minimal_analytic_families (R : LocalDiscReturnNeighborhood N)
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
              C'.FamilyAnalyticPhysicalTime S' R (pow_pos ht 2).ne' G'.localized.geometry ∧
              ∀ (η : P.frequencies)
                (x : (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G'.localized.geometry η).flowTube),
                DenseRange (fun u : Ici (0 : ℝ) =>
                  (C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G'.localized.geometry η).tubeFlow u.val x) := by
  obtain ⟨C',hsub,hpos,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_analytic_physical_time_families R e he hzero hm he0 D hs hτ hK hr
  refine ⟨C',hsub,hpos,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G',Q,hcoh,hlinear,hanalytic⟩ := hfamilies t ht htt0
  exact ⟨P,S',hlo,hup,G',Q,hcoh,hlinear,hanalytic,
    C'.family_tubes_forward_dense S' R (pow_pos ht 2).ne' G'.localized.geometry hcoh⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

