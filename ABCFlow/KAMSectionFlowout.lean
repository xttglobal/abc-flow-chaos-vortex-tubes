/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFamilySeparation

/-! Literal manuscript true-core section boxes and closed-roof flowouts.
The numerical-center boxes are different sets. No invariance of a box or
its full flowout is presumed. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM

def trueCoreBox (m : Plane) (r : ℝ) : Set Plane :=
  {u | ∀ i : Fin 2, |u i-m i| ≤ r}

def sectionFlowout (c : Core) (τ : Plane → ℝ) (E : Set Plane) : Set Torus :=
  {y | ∃ u ∈ E, ∃ s ∈ Icc 0 (τ u), torusFlow s (physicalSection c u)=y}

theorem trueCoreBox_eq_closedBall (m : Plane) {r : ℝ} (hr : 0 ≤ r) :
    trueCoreBox m r=Metric.closedBall m r := by
  ext u
  simp only [trueCoreBox,mem_setOf_eq,Metric.mem_closedBall,dist_pi_le_iff hr,Real.dist_eq]

theorem trueCoreBox_mono (m : Plane) {r s : ℝ} (hrs : r ≤ s) :
    trueCoreBox m r ⊆ trueCoreBox m s := fun _ hu i => (hu i).trans hrs

theorem sectionFlowout_mono (c : Core) (τ : Plane → ℝ) {E F : Set Plane} (hEF : E ⊆ F) :
    sectionFlowout c τ E ⊆ sectionFlowout c τ F := by
  rintro y ⟨u,hu,s,hs,he⟩
  exact ⟨u,hEF hu,s,hs,he⟩

namespace AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)

def trueCoreFlowTube (r : ℝ) : Set Torus := sectionFlowout c N.time (trueCoreBox m r)

theorem trueCoreFlowTube_mono {r s : ℝ} (hrs : r ≤ s) :
    N.trueCoreFlowTube r ⊆ N.trueCoreFlowTube s :=
  sectionFlowout_mono c N.time (trueCoreBox_mono m hrs)

end AnalyticAreaReturnNeighborhood
namespace NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

theorem familyTubeUnion_subset_sectionFlowout (R : LocalDiscReturnNeighborhood N)
    (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain) {E : Set Plane}
    (hE : C.sectionUnion S ⊆ E) :
    C.familyTubeUnion S R hρ G ⊆ sectionFlowout c N.time E := by
  intro y hy
  obtain ⟨η,q,hq⟩ := mem_iUnion.mp hy
  have hu : C.sectionCircle (S.data η) q.val.1 ∈ C.sectionUnion S := by
    rw [C.section_union_eq S]
    exact mem_iUnion.mpr ⟨η,⟨q.val.1,rfl⟩⟩
  exact ⟨C.sectionCircle (S.data η) q.val.1,hE hu,q.val.2,q.property,hq⟩

theorem familyTubeUnion_subset_trueCoreFlowTube (R : LocalDiscReturnNeighborhood N)
    (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain) {r : ℝ}
    (hE : C.sectionUnion S ⊆ trueCoreBox m r) :
    C.familyTubeUnion S R hρ G ⊆ N.trueCoreFlowTube r :=
  C.familyTubeUnion_subset_sectionFlowout S R hρ G hE

end NormalFormChartNeighborhood
end ABCFlow.KAM
