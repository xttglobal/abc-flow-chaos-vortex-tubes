/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSolidAmbientTopology
import ABCFlow.KAMFilledDensityFamilies

/-! Solid embeddings for the literal members of one retained filled family.
Their ambient frontiers are the existing family tori; the full solids stay
inside the manuscript's true-core flow neighborhood. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm DiscGeometry
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
variable (R : LocalDiscReturnNeighborhood N) (hρ : 0 < ρ)
variable (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ) = K) (hzero : K 0 = 0)
variable {r : ℝ} (G : C.FilledFamilyGeometry S R e hρ.ne' r)

def familySolidEmbedding (η : Ω) : Disc × Circle → Torus :=
  C.solidTorusEmbedding (S.data η) R hρ e he hzero
    (G.closure_source η) (G.closure_chart η) (fun _ hu => (G.section_mem η hu).1)

theorem family_solid_embedding_closed (η : Ω) :
    Topology.IsClosedEmbedding (C.familySolidEmbedding S R hρ e he hzero G η) :=
  C.solid_torus_embedding_closed (S.data η) R hρ e he hzero
    (G.closure_source η) (G.closure_chart η) (fun _ hu => (G.section_mem η hu).1)

theorem family_solid_embedding_range (η : Ω) :
    range (C.familySolidEmbedding S R hρ e he hzero G η) =
      sectionFlowout c N.time (C.sectionFilledDisc (S.data η)) :=
  C.solid_torus_embedding_range (S.data η) R hρ e he hzero
    (G.closure_source η) (G.closure_chart η) (fun _ hu => (G.section_mem η hu).1)

theorem family_solid_embedding_invariant (η : Ω) (t : ℝ) :
    torusFlow t '' range (C.familySolidEmbedding S R hρ e he hzero G η) =
      range (C.familySolidEmbedding S R hρ e he hzero G η) :=
  C.solid_torus_embedding_invariant (S.data η) R hρ e he hzero
    (G.closure_source η) (G.closure_chart η) (fun _ hu => (G.section_mem η hu).1) t

theorem family_solid_embedding_contained (η : Ω) :
    range (C.familySolidEmbedding S R hρ e he hzero G η) ⊆ N.trueCoreFlowTube r := by
  rw [C.family_solid_embedding_range]
  exact sectionFlowout_mono c N.time (fun _ hu => (G.section_mem η hu).2)

theorem family_solid_embedding_frontier
    (hpositive : ∀ w ∈ C.domain, 0 < density c (N.normalFormSectionChart z H w)) (η : Ω) :
    frontier (range (C.familySolidEmbedding S R hρ e he hzero G η)) =
      (C.familyCircleReturnData S R hρ.ne' G.localized.geometry η).flowTube :=
  C.solid_torus_frontier (S.data η) R hρ e he hzero
    (G.closure_source η) (G.closure_chart η) (fun _ hu => (G.section_mem η hu).1)
    (fun w hw => (hpositive w (G.closure_chart η hw)).ne')

theorem family_solid_core_orbit_interior (hcore : density c m ≠ 0) (η : Ω) :
    range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆
      interior (range (C.familySolidEmbedding S R hρ e he hzero G η)) :=
  C.solid_torus_core_orbit_interior (S.data η) R hρ e he hzero
    (G.closure_source η) (G.closure_chart η) (fun _ hu => (G.section_mem η hu).1) hcore

theorem family_solid_frontier_union
    (hpositive : ∀ w ∈ C.domain, 0 < density c (N.normalFormSectionChart z H w)) :
    (⋃ η : Ω, frontier (range (C.familySolidEmbedding S R hρ e he hzero G η))) =
      C.familyTubeUnion S R hρ.ne' G.localized.geometry := by
  simp only [C.family_solid_embedding_frontier S R hρ e he hzero G hpositive,familyTubeUnion]

end ABCFlow.KAM.NormalFormChartNeighborhood
