/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RenewalZeroVisits
import ABCFlow.PhysicalChartIdentification
import ABCFlow.InducedSectionEmbedding

/-! Exact identification of the original induced N0 invariant set with the
N0 slice of the full physical section invariant set. Compression retains the
given actual orbit. The full one-leg return map is not restricted to N0;
its induced map uses the existing one- and eight-leg physical branches. -/
set_option autoImplicit false
set_option maxHeartbeats 1000000
noncomputable section
namespace ABCFlow.InducedSectionEquality
open Set SectionLegData

theorem edge_pair_injective (e d : Fin 9)
    (hs : Geometry.source e = Geometry.source d)
    (ht : Geometry.target e = Geometry.target d) : e = d := by
  fin_cases e <;> fin_cases d <;>
    norm_num [Geometry.source, Geometry.target, Fin.ext_iff] at *

variable (L : SectionLegData) (o : ChartSymbolicSystem.Orbit L)

def vertices : ℤ → Fin 8 := fun n => (o.val n).1

theorem vertices_edge (n : ℤ) : RenewalZeroVisits.Edge (vertices L o n)
    (vertices L o (n + 1)) := by
  obtain ⟨e, hs, ht, _⟩ := o.property n
  exact ⟨e, hs, ht⟩

abbrev Visit := RenewalZeroVisits.Visit (vertices L o)

def nextVisit := RenewalZeroVisits.next (vertices L o) (vertices_edge L o)
def visitStep := RenewalZeroVisits.step (vertices L o) (vertices_edge L o)

theorem map_at_edge (n : ℤ) (e : Fin 9)
    (hs : Geometry.source e = (o.val n).1)
    (ht : Geometry.target e = (o.val (n + 1)).1) :
    L.map e (o.val n).2 = ((o.val (n + 1)).2 : Plane) := by
  obtain ⟨d, hds, hdt, hd⟩ := o.property n
  have he := edge_pair_injective d e (hds.trans hs.symm) (hdt.trans ht.symm)
  subst d
  exact hd

def shortParameter (n : Visit L o) (h : vertices L o (n.val + 1) = 0) : L.Short :=
  ⟨((o.val n.val).2, (o.val (n.val + 1)).2),
    map_at_edge L o n.val 0 n.property.symm h.symm⟩

theorem long_vertices (n : Visit L o) (h : vertices L o (n.val + 1) ≠ 0)
    (k : ℕ) (hk : k ≤ 8) : vertices L o (n.val + k) = Fin.ofNat 8 k := by
  have he : RenewalZeroVisits.Edge 0 (vertices L o (n.val + 1)) := by
    simpa only [n.property] using vertices_edge L o n.val
  exact RenewalZeroVisits.long_forward (vertices L o) (vertices_edge L o)
    n.val n.property ((RenewalZeroVisits.edge_from_zero he).resolve_left h) k hk

def longParameter (n : Visit L o) (h : vertices L o (n.val + 1) ≠ 0) : L.Long := by
  refine ⟨fun i => (o.val (n.val + i.val)).2, ?_⟩
  intro i
  let e : Fin 9 := ⟨i.val + 1, by omega⟩
  have hs0 : Geometry.source e = Fin.ofNat 8 i.val := by fin_cases i <;> rfl
  have ht0 : Geometry.target e = Fin.ofNat 8 (i.val + 1) := by fin_cases i <;> rfl
  have hs : Geometry.source e = (o.val (n.val + i.val)).1 :=
    hs0.trans (long_vertices L o n h i.val (by omega)).symm
  have ht : Geometry.target e = (o.val (n.val + i.val + 1)).1 := by
    simpa only [vertices, Nat.cast_add, Nat.cast_one, add_assoc] using
      ht0.trans (long_vertices L o n h (i.val + 1) (by omega)).symm
  simpa only [Fin.val_castSucc, Fin.val_succ, Nat.cast_add, Nat.cast_one, add_assoc]
    using map_at_edge L o (n.val + i.val) e hs ht

def parameter (n : Visit L o) : L.Short ⊕ L.Long :=
  if h : vertices L o (n.val + 1) = 0 then Sum.inl (shortParameter L o n h)
  else Sum.inr (longParameter L o n h)

def toDomain (n : Visit L o) : L.returnData.domain :=
  L.parameters.sourceHomeomorph (parameter L o n)

theorem toDomain_point (n : Visit L o) :
    (toDomain L o n : Torus) = rectanglePoint 0 (o.val n.val).2 := by
  unfold toDomain parameter
  split_ifs
  · rfl
  · change rectanglePoint 0 (o.val (n.val + 0)).2 = _
    simp only [add_zero]

theorem toDomain_return (n : Visit L o) :
    L.returnData.returnPoint (toDomain L o n) =
      (toDomain L o (nextVisit L o n) : Torus) := by
  rw [toDomain_point]
  change L.parameters.data.returnPoint (L.parameters.sourceHomeomorph (parameter L o n)) = _
  rw [L.parameters.data_returnPoint]
  unfold parameter
  split_ifs with h
  · change torusFlow (L.shortTime (shortParameter L o n h))
      (L.shortSource (shortParameter L o n h)) = _
    rw [L.short_flow_eq]
    simp [nextVisit, RenewalZeroVisits.next, h, shortParameter]
  · change torusFlow (L.longTime (longParameter L o n h))
      (longPoint (longParameter L o n h) 0) = _
    rw [(L.long_return (longParameter L o n h)).2.1]
    simp [nextVisit, RenewalZeroVisits.next, h, longPoint, longCoordinate,
      longParameter, vertex]

/-- A two-sided chart orbit based at vertex zero compresses to the original
physical induced orbit through exactly the same physical point. -/
theorem compress (h0 : vertices L o 0 = 0) :
    ChartSymbolicSystem.evaluate L o ∈ L.horseshoe.invariantSet := by
  let n0 : Visit L o := ⟨0, h0⟩
  let q : ℤ → L.returnData.domain := fun k => toDomain L o ((visitStep L o ^ k) n0)
  have hq : q ∈ L.returnData.Orbit := by
    intro k
    change L.returnData.returnPoint (toDomain L o ((visitStep L o ^ k) n0)) =
      (toDomain L o ((visitStep L o ^ (k + 1)) n0) : Torus)
    rw [add_comm k 1, zpow_add, zpow_one, Equiv.Perm.mul_apply]
    exact toDomain_return L o _
  change ChartSymbolicSystem.evaluate L o ∈ L.returnData.invariantSet
  refine ⟨⟨q, hq⟩, ?_⟩
  change (toDomain L o ((visitStep L o ^ (0 : ℤ)) n0) : Torus) = _
  rw [zpow_zero]
  rw [toDomain_point]
  change rectanglePoint 0 (o.val 0).2 = rectanglePoint (vertices L o 0) (o.val 0).2
  rw [h0]

end ABCFlow.InducedSectionEquality

namespace ABCFlow

/-- The paper's exact set equality, without any derivative cone premise. -/
theorem certified_induced_invariantSet_eq_full_inter_N0 :
    certifiedReturnSystem.invariantSet =
      FullSectionFactor.invariantSet certifiedLegData ∩ N0 := by
  apply Set.Subset.antisymm
  · intro x hx
    exact ⟨certifiedLegData.induced_invariantSet_subset_full hx,
      certifiedReturnSystem.subset_N0 hx⟩
  · rintro x ⟨hx, hn⟩
    rw [← certified_chart_invariantSet_eq_physical] at hx
    obtain ⟨o, rfl⟩ := hx
    have h0 : InducedSectionEquality.vertices certifiedLegData o 0 = 0 := by
      by_contra h
      exact Set.disjoint_left.mp (rectangles_pairwise_disjoint h)
        (ChartSymbolicSystem.point_mem (o.val 0)) hn
    exact InducedSectionEquality.compress certifiedLegData o h0

end ABCFlow

