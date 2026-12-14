/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DiscSuspensionProduct
import ABCFlow.KAMFilledReturnData

/-! The same physical filling as an embedded solid product, with its original
boundary torus and core orbit. Ambient frontier/interior is not inferred here. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.CompactReturnData
open DiscGeometry

theorem boundary_strip_image_eq_circle_tube (D : CompactReturnData Disc) (Dc : CompactReturnData Circle)
    (hp : ∀ w, D.point (boundary w)=Dc.point w) (hr : ∀ w, D.roof (boundary w)=Dc.roof w) :
    D.stripPoint '' {p | p.val.1 ∈ range boundary}=Dc.flowTube := by
  apply Subset.antisymm
  · rintro _ ⟨p,⟨w,hw⟩,rfl⟩
    have ht : p.val.2 ∈ Icc 0 (Dc.roof w) := by simpa only [closedStrip,mem_setOf_eq,← hw,hr] using p.property
    refine ⟨⟨(w,p.val.2),ht⟩,?_⟩
    change torusFlow p.val.2 (Dc.point w)=torusFlow p.val.2 (D.point p.val.1)
    rw [← hw,hp]
  · rintro _ ⟨q,rfl⟩
    have ht : q.val.2 ∈ Icc 0 (D.roof (boundary q.val.1)) := by simpa only [closedStrip,mem_setOf_eq,hr] using q.property
    refine ⟨⟨(boundary q.val.1,q.val.2),ht⟩,⟨q.val.1,rfl⟩,?_⟩
    change torusFlow q.val.2 (D.point (boundary q.val.1))=torusFlow q.val.2 (Dc.point q.val.1)
    rw [hp]

theorem center_strip_image_eq (D : CompactReturnData Disc) :
    D.stripPoint '' {p | p.val.1=DiscGeometry.center}=
      (fun t : ℝ => torusFlow t (D.point DiscGeometry.center)) '' Icc 0 (D.roof DiscGeometry.center) := by
  apply Subset.antisymm
  · rintro _ ⟨p,hp,rfl⟩
    change p.val.1=DiscGeometry.center at hp
    refine ⟨p.val.2,by simpa only [closedStrip,mem_setOf_eq,hp] using p.property,?_⟩
    change torusFlow p.val.2 (D.point DiscGeometry.center)=torusFlow p.val.2 (D.point p.val.1)
    rw [hp]
  · rintro _ ⟨t,ht,rfl⟩
    exact ⟨⟨(DiscGeometry.center,t),ht⟩,rfl,rfl⟩

theorem center_strip_image_eq_orbit (D : CompactReturnData Disc)
    (hf : D.baseMap DiscGeometry.center=DiscGeometry.center) :
    D.stripPoint '' {p | p.val.1=DiscGeometry.center}=
      range (fun t : ℝ => torusFlow t (D.point DiscGeometry.center)) := by
  rw [D.center_strip_image_eq]
  have hper : Function.Periodic (fun t : ℝ => torusFlow t (D.point DiscGeometry.center))
      (D.roof DiscGeometry.center) := by
    intro t
    change torusFlow (t+D.roof DiscGeometry.center) (D.point DiscGeometry.center)=
      torusFlow t (D.point DiscGeometry.center)
    rw [Flow.map_add,D.endpoint,hf]
  letI : Fact (0 < D.roof DiscGeometry.center) := ⟨D.roof_pos _⟩
  apply Subset.antisymm
  · rintro _ ⟨t,_,rfl⟩
    exact ⟨t,rfl⟩
  · rintro _ ⟨t,rfl⟩
    let u := AddCircle.equivIco (D.roof DiscGeometry.center) 0 (t : AddCircle (D.roof DiscGeometry.center))
    have hu : (u : ℝ) ∈ Icc 0 (D.roof DiscGeometry.center) :=
      ⟨u.property.1,by simpa using u.property.2.le⟩
    have he : ((u : ℝ) : AddCircle (D.roof DiscGeometry.center))=
        (t : AddCircle (D.roof DiscGeometry.center)) := AddCircle.coe_equivIco
    refine ⟨u,hu,?_⟩
    simpa only [Function.Periodic.lift_coe] using congrArg hper.lift he

end ABCFlow.CompactReturnData

namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm DiscGeometry
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem circle_mem_closed_filling (hρ : 0<ρ) (w : Circle) : L.physicalCircle ρ w ∈ L.physicalClosedDisc ρ := by
  have hp := (L.phaseDiscHomeomorph hρ (boundary w)).property
  simpa only [show ((L.phaseDiscHomeomorph hρ (boundary w)) : ℂ)=L.physicalCircle ρ w from
    L.phase_disc_homeomorph_boundary hρ w] using hp

theorem filled_circle_chart (hρ : 0<ρ) (hdom : L.physicalClosedDisc ρ ⊆ C.domain) :
    range (L.physicalCircle ρ) ⊆ C.domain := by
  rintro _ ⟨w,rfl⟩
  exact hdom (circle_mem_closed_filling L hρ w)

theorem filled_circle_return (R : LocalDiscReturnNeighborhood N) (hρ : 0<ρ)
    (hR : C.sectionFilledDisc L ⊆ R.domain) : range (C.sectionCircle L) ⊆ R.domain := by
  rintro _ ⟨w,rfl⟩
  exact hR ⟨L.physicalCircle ρ w,circle_mem_closed_filling L hρ w,rfl⟩

variable (R : LocalDiscReturnNeighborhood N) (hρ : 0<ρ)
variable (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
variable (hs : L.physicalClosedDisc ρ ⊆ e.source) (hdom : L.physicalClosedDisc ρ ⊆ C.domain)
variable (hR : C.sectionFilledDisc L ⊆ R.domain)

theorem filled_return_roof_center :
    (C.filledReturnData L R hρ e he hzero hs hdom hR).roof DiscGeometry.center=T := by
  change N.time (N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ DiscGeometry.center))=T
  rw [show ((L.phaseDiscHomeomorph hρ DiscGeometry.center) : ℂ)=0 from
    L.phase_disc_homeomorph_zero hρ,C.section_zero,N.time_at_core]

def solidTorusHomeomorph : Disc × Circle ≃ₜ sectionFlowout c N.time (C.sectionFilledDisc L) :=
  ((C.filledReturnData L R hρ e he hzero hs hdom hR).physicalSolidTorusHomeomorph
    (C.filledReturnIsotopy L R hρ e he hzero hs hdom hR)).trans
      (Homeomorph.setCongr (C.filled_return_flowTube L R hρ e he hzero hs hdom hR))

def solidTorusEmbedding : Disc × Circle → Torus :=
  (C.filledReturnData L R hρ e he hzero hs hdom hR).physicalSolidTorusEmbedding
    (C.filledReturnIsotopy L R hρ e he hzero hs hdom hR)

theorem solid_torus_embedding_closed :
    Topology.IsClosedEmbedding (C.solidTorusEmbedding L R hρ e he hzero hs hdom hR) :=
  (C.filledReturnData L R hρ e he hzero hs hdom hR).physicalSolidTorusEmbedding_closed _

theorem solid_torus_embedding_range :
    range (C.solidTorusEmbedding L R hρ e he hzero hs hdom hR)=
      sectionFlowout c N.time (C.sectionFilledDisc L) :=
  ((C.filledReturnData L R hρ e he hzero hs hdom hR).physicalSolidTorusEmbedding_range _).trans
    (C.filled_return_flowTube L R hρ e he hzero hs hdom hR)

theorem solid_torus_embedding_invariant (t : ℝ) :
    torusFlow t '' range (C.solidTorusEmbedding L R hρ e he hzero hs hdom hR)=
      range (C.solidTorusEmbedding L R hρ e he hzero hs hdom hR) :=
  (C.filledReturnData L R hρ e he hzero hs hdom hR).physicalSolidTorusEmbedding_invariant _ t

theorem solid_torus_embedding_boundary :
    C.solidTorusEmbedding L R hρ e he hzero hs hdom hR '' {x | x.1 ∈ range boundary}=
      (C.circleReturnData L R hρ.ne' (C.filled_circle_chart L hρ hdom)
        (C.filled_circle_return L R hρ hR)).flowTube := by
  rw [solidTorusEmbedding,CompactReturnData.physicalSolidTorusEmbedding_boundary]
  exact CompactReturnData.boundary_strip_image_eq_circle_tube _ _
    (C.filled_return_point_boundary L R hρ e he hzero hs hdom hR)
    (C.filled_return_roof_boundary L R hρ e he hzero hs hdom hR)

theorem solid_torus_embedding_core :
    C.solidTorusEmbedding L R hρ e he hzero hs hdom hR '' {x | x.1=DiscGeometry.center}=
      range (fun t : ℝ => torusFlow t (physicalSection c m)) := by
  rw [solidTorusEmbedding,CompactReturnData.physicalSolidTorusEmbedding_core,
    CompactReturnData.center_strip_image_eq_orbit _ (L.phase_disc_return_zero hρ e he hzero hs),
    C.filled_return_point_center]

end ABCFlow.KAM.NormalFormChartNeighborhood
