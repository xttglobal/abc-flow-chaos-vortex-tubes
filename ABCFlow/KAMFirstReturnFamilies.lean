/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCircleReturnData
import ABCFlow.RotationSuspensionTorus

/-! Actual same-map section families inside the first-return disc, with
literal invariant embedded topological flow tori at every chosen frequency. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem family_section_circle_mem {U : Set Plane} (G : C.FamilyGeometry S U)
    (η : Ω) (w : Circle) : C.sectionCircle (S.data η) w ∈ U := by
  apply G.section_mem
  rw [C.section_union_eq S]
  exact mem_iUnion.mpr ⟨η,⟨w,rfl⟩⟩

def familyCircleReturnData (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (η : Ω) : CompactReturnData Circle :=
  C.circleReturnData (S.data η) R hρ (C.family_circle_mem S G.physical_mem η)
    (by rintro p ⟨w,rfl⟩; exact C.family_section_circle_mem S G η w)

theorem familyCircleReturnData_point (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (η : Ω) (w : Circle) :
    (C.familyCircleReturnData S R hρ G η).point w=
      physicalSection c (C.sectionCircle (S.data η) w) := rfl

theorem familyCircleReturnData_roof (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (η : Ω) (w : Circle) :
    (C.familyCircleReturnData S R hρ G η).roof w=N.time (C.sectionCircle (S.data η) w) := rfl

theorem familyCircleReturnData_base (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (η : Ω) (w : Circle) :
    (C.familyCircleReturnData S R hρ G η).baseMap w=w*Circle.exp (η : ℝ) := rfl

theorem uniform_first_return_families (R : LocalDiscReturnNeighborhood N) {α τ s : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            ∃ G : C'.FamilyGeometry S' R.domain,
              ∀ η : P.frequencies, ∃ e : Circle × Circle → Torus,
                Topology.IsClosedEmbedding e ∧
                range e=(C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G η).flowTube ∧
                ∀ r : ℝ, torusFlow r '' range e=range e := by
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_neighborhood_families D hs hτ hK R.domain_nhds
  refine ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G⟩ := hfamilies t ht htt0
  refine ⟨P,S',hlo,hup,G,?_⟩
  intro η
  let Dη := C'.familyCircleReturnData S' R (pow_pos ht 2).ne' G η
  have hrot : ∀ w, Dη.baseMap w=w*Circle.exp (η : ℝ) := fun _ => rfl
  exact ⟨Dη.physicalTorusEmbedding (η : ℝ) hrot,
    Dη.physicalTorusEmbedding_closed (η : ℝ) hrot,
    Dη.physicalTorusEmbedding_range (η : ℝ) hrot,
    Dη.physicalTorusEmbedding_invariant (η : ℝ) hrot⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

