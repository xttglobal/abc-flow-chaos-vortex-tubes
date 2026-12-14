/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftSeparation
import ABCFlow.GenericTubeSeparation
import ABCFlow.KAMFamilyAmbientVolume

/-! Pairwise separation of the literal same-family full physical tori. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem family_section_circles_disjoint {U : Set Plane} (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S U) (ω η : Ω) (hne : ω ≠ η) :
    Disjoint (range (C.sectionCircle (S.data ω))) (range (C.sectionCircle (S.data η))) := by
  apply Set.disjoint_range_iff.mpr
  intro w v he
  have hw := C.family_circle_mem S G.physical_mem ω ⟨w,rfl⟩
  have hv := C.family_circle_mem S G.physical_mem η ⟨v,rfl⟩
  have hphys := C.section_injOn hw hv he
  change ρ • (S.data ω).invariantCircle w=ρ • (S.data η).invariantCircle v at hphys
  have hi : (S.data ω).invariantCircle w=(S.data η).invariantCircle v :=
    (smul_right_injective ℂ hρ) hphys
  exact Set.disjoint_range_iff.mp (S.invariant_circle_ranges_disjoint ω η hne) w v hi

theorem family_return_bases_disjoint (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) (ω η : Ω) (hne : ω ≠ η) :
    Disjoint (range (C.familyCircleReturnData S R hρ G ω).point)
      (range (C.familyCircleReturnData S R hρ G η).point) := by
  apply Set.disjoint_range_iff.mpr
  intro w v he
  have hp := R.section_injective
    (Metric.ball_subset_closedBall (R.domain_ball (C.family_section_circle_mem S G ω w)))
    (Metric.ball_subset_closedBall (R.domain_ball (C.family_section_circle_mem S G η v))) he
  exact Set.disjoint_range_iff.mp (C.family_section_circles_disjoint S hρ G ω η hne) w v hp

theorem family_tubes_pairwise_disjoint (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (G : C.FamilyGeometry S R.domain) :
    Pairwise (fun ω η : Ω =>
      Disjoint (C.familyCircleReturnData S R hρ G ω).flowTube
        (C.familyCircleReturnData S R hρ G η).flowTube) := by
  intro ω η hne
  exact (C.familyCircleReturnData S R hρ G ω).flowTube_disjoint
    (C.familyCircleReturnData S R hρ G η) rfl (C.family_return_bases_disjoint S R hρ G ω η hne)

end ABCFlow.KAM.NormalFormChartNeighborhood
