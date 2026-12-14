/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSolidFamilies

/-! One uniform family packet retaining the actual solid embeddings and the
same compact positive-volume separated analytic boundary tori. Concrete
nonzero twist remains an explicit input to the family construction. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology MeasureTheory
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

structure SolidFamilyGeometry : Prop where
  closed : ∀ η : Ω, Topology.IsClosedEmbedding (C.familySolidEmbedding S R hρ e he hzero G η)
  contained : ∀ η : Ω, range (C.familySolidEmbedding S R hρ e he hzero G η) ⊆ N.trueCoreFlowTube r
  invariant : ∀ (η : Ω) (t : ℝ),
    torusFlow t '' range (C.familySolidEmbedding S R hρ e he hzero G η) =
      range (C.familySolidEmbedding S R hρ e he hzero G η)
  frontier_eq : ∀ η : Ω, frontier (range (C.familySolidEmbedding S R hρ e he hzero G η)) =
    (C.familyCircleReturnData S R hρ.ne' G.localized.geometry η).flowTube
  core_interior : ∀ η : Ω, range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆
    interior (range (C.familySolidEmbedding S R hρ e he hzero G η))
  frontier_union_compact : IsCompact (⋃ η : Ω,
    frontier (range (C.familySolidEmbedding S R hρ e he hzero G η)))
  frontier_union_positive : 0 < (volume : Measure Torus) (⋃ η : Ω,
    frontier (range (C.familySolidEmbedding S R hρ e he hzero G η)))
  frontiers_separated : Pairwise (fun ω η : Ω =>
    Disjoint (frontier (range (C.familySolidEmbedding S R hρ e he hzero G ω)))
      (frontier (range (C.familySolidEmbedding S R hρ e he hzero G η))))
  frontiers_analytic : ∀ η : Ω, Nonempty (EmbeddedAnalyticInvariantTorus
    (frontier (range (C.familySolidEmbedding S R hρ e he hzero G η))))

theorem solidFamilyGeometry_of_filled
    (hpositive : ∀ w ∈ C.domain, 0 < density c (N.normalFormSectionChart z H w))
    (hcore : density c m ≠ 0) : C.SolidFamilyGeometry S R hρ e he hzero G := by
  refine ⟨C.family_solid_embedding_closed S R hρ e he hzero G,
    C.family_solid_embedding_contained S R hρ e he hzero G,
    C.family_solid_embedding_invariant S R hρ e he hzero G,
    C.family_solid_embedding_frontier S R hρ e he hzero G hpositive,
    C.family_solid_core_orbit_interior S R hρ e he hzero G hcore,?_,?_,?_,?_⟩
  · rw [C.family_solid_frontier_union S R hρ e he hzero G hpositive]
    exact G.localized.compact
  · rw [C.family_solid_frontier_union S R hρ e he hzero G hpositive]
    exact G.localized.positive
  · simpa only [C.family_solid_embedding_frontier S R hρ e he hzero G hpositive]
      using G.localized.separated
  · intro η
    rw [C.family_solid_embedding_frontier S R hρ e he hzero G hpositive]
    exact G.localized.analytic η

theorem uniform_solid_families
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
            S'.lowerRadius = 1/2 ∧ S'.upperRadius = 5/2 ∧
            ∃ G' : C'.FilledFamilyGeometry S' R e (pow_pos ht 2).ne' r,
              C'.SolidFamilyGeometry S' R (pow_pos ht 2) e he hzero G' := by
  obtain ⟨C',hsub,hpositive,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C.uniform_positive_density_filled_families R hm e he he0 hzero D hs hτ hK hr
  refine ⟨C',hsub,hpositive,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G'⟩ := hfamilies t ht htt0
  exact ⟨P,S',hlo,hup,G',C'.solidFamilyGeometry_of_filled S' R (pow_pos ht 2) e he hzero
    G' hpositive (density_pos_on_fluxBox c hm).ne'⟩

end ABCFlow.KAM.NormalFormChartNeighborhood
