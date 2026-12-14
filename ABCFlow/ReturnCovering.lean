/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoveringComposition
import ABCFlow.ReturnHorseshoeConstruction
import ABCFlow.SectionCharts

/-!
Path-crossing relations on the exact N0 chart supply the finite realization
input of the original return-horseshoe target. Source and target coordinates
below are those of the actual physical first-return data.
-/

set_option autoImplicit false

namespace ABCFlow.CompactReturnData

open Set PlanarCrossing

noncomputable def sourceCoordinate (D : CompactReturnData) (x : D.domain) : HSet.square :=
  (rectangleHomeomorph 0).symm ⟨x, D.subset_N0 x.property⟩

noncomputable def targetCoordinate (D : CompactReturnData) (x : D.domain) : HSet.square :=
  (rectangleHomeomorph 0).symm ⟨D.returnPoint x, (D.firstReturn x).2.1⟩

theorem sourceCoordinate_continuous (D : CompactReturnData) : Continuous D.sourceCoordinate :=
  (rectangleHomeomorph 0).symm.continuous.comp (continuous_subtype_val.subtype_mk _)

theorem targetCoordinate_continuous (D : CompactReturnData) : Continuous D.targetCoordinate :=
  (rectangleHomeomorph 0).symm.continuous.comp (D.returnPoint_continuous.subtype_mk _)

theorem sourceCoordinate_projects (D : CompactReturnData) (x : D.domain) :
    project ((Geometry.rectangles 0).chart (D.sourceCoordinate x)) = (x : Torus) := by
  change ((rectangleHomeomorph 0) ((rectangleHomeomorph 0).symm
    ⟨x, D.subset_N0 x.property⟩) : Torus) = _
  rw [Homeomorph.apply_symm_apply]

theorem targetCoordinate_projects (D : CompactReturnData) (x : D.domain) :
    project ((Geometry.rectangles 0).chart (D.targetCoordinate x)) = D.returnPoint x := by
  change ((rectangleHomeomorph 0) ((rectangleHomeomorph 0).symm
    ⟨D.returnPoint x, (D.firstReturn x).2.1⟩) : Torus) = _
  rw [Homeomorph.apply_symm_apply]

theorem sourceCoordinate_eq_iff (D : CompactReturnData) (x : D.domain)
    {u : Plane} (hu : u ∈ HSet.square) :
    (D.sourceCoordinate x : Plane) = u ↔ (x : Torus) = project ((Geometry.rectangles 0).chart u) := by
  constructor
  · intro h
    rw [← D.sourceCoordinate_projects x, h]
  · intro h
    apply rectangle_chart_injOn 0 (D.sourceCoordinate x).property hu
    exact (D.sourceCoordinate_projects x).trans h

theorem targetCoordinate_eq_iff (D : CompactReturnData) (x : D.domain)
    {u : Plane} (hu : u ∈ HSet.square) :
    (D.targetCoordinate x : Plane) = u ↔ D.returnPoint x = project ((Geometry.rectangles 0).chart u) := by
  constructor
  · intro h
    rw [← D.targetCoordinate_projects x, h]
  · intro h
    apply rectangle_chart_injOn 0 (D.targetCoordinate x).property hu
    exact (D.targetCoordinate_projects x).trans h

def coordinateRelation (D : CompactReturnData) (label : D.domain → Fin 2)
    (b : Fin 2) (u v : Plane) : Prop :=
  ∃ x : D.domain, (D.sourceCoordinate x : Plane) = u ∧ label x = b ∧
    (D.targetCoordinate x : Plane) = v

theorem coordinateRelation_closed (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (b : Fin 2) : ClosedRelation (D.coordinateRelation label b) := by
  letI : CompactSpace D.domain := isCompact_iff_compactSpace.mp D.compact
  let e : D.domain → HSet.square × HSet.square := fun x => (D.sourceCoordinate x, D.targetCoordinate x)
  have he : Continuous e := D.sourceCoordinate_continuous.prodMk D.targetCoordinate_continuous
  have hT : IsCompact (label ⁻¹' {b}) := (isClosed_singleton.preimage hl).isCompact
  have himage : e '' (label ⁻¹' {b}) =
      {p : HSet.square × HSet.square | D.coordinateRelation label b p.1 p.2} := by
    ext p
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x, rfl, hx, rfl⟩
    · rintro ⟨x, hs, hl, ht⟩
      exact ⟨x, hl, Prod.ext (Subtype.ext hs) (Subtype.ext ht)⟩
  rw [ClosedRelation, ← himage]
  exact (hT.image he).isClosed

/-- Both crossing branch relations produce the finite coded constraints
used by the original compact return construction. All integer times and
all two-symbol sequences are included. -/
theorem finiteRealization_of_crossings (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (hcross : ∀ b, CrossesRelation (D.coordinateRelation label b)) :
    D.FiniteRealization label := by
  classical
  intro a s
  obtain ⟨u, hu⟩ := exists_relation_orbit (fun n => D.coordinateRelation label (a n))
    (fun n => hcross (a n)) (fun n => D.coordinateRelation_closed label hl (a n))
  choose x hs hx ht using hu
  refine ⟨x, ?_⟩
  intro n _
  refine ⟨hx n, ?_⟩
  calc
    D.returnPoint (x n) = project ((Geometry.rectangles 0).chart (D.targetCoordinate (x n))) :=
      (D.targetCoordinate_projects (x n)).symm
    _ = project ((Geometry.rectangles 0).chart (u (n + 1))) := by rw [ht n]
    _ = project ((Geometry.rectangles 0).chart (D.sourceCoordinate (x (n + 1)))) := by rw [hs (n + 1)]
    _ = (x (n + 1) : Torus) := D.sourceCoordinate_projects (x (n + 1))

theorem fullShiftClaim_of_crossings (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (hcross : ∀ b, CrossesRelation (D.coordinateRelation label b)) :
    FullShiftClaim :=
  D.fullShiftClaim_of_finite_returns label hl (D.finiteRealization_of_crossings label hl hcross)

end ABCFlow.CompactReturnData
