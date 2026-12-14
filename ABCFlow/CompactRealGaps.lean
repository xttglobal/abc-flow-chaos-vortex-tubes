/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Bases
import Mathlib.Topology.Instances.Real.Lemmas

/-! Countable bounded gaps and the exact bounded complement of a compact real set. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.CompactRealGaps
open Set Function

def gaps (S : Set ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ S ∧ p.2 ∈ S ∧ p.1 < p.2 ∧ Disjoint (Ioo p.1 p.2) S}

abbrev Gap (S : Set ℝ) := ↥(gaps S)

def gapInterval {S : Set ℝ} (g : Gap S) : Set ℝ := Ioo g.val.1 g.val.2

theorem gap_cuts {S : Set ℝ} (g : Gap S) {x : ℝ} (hx : x ∈ gapInterval g) :
    IsGreatest (S ∩ Iic x) g.val.1 ∧ IsLeast (S ∩ Ici x) g.val.2 := by
  rcases g.property with ⟨ha, hb, _, hd⟩
  constructor
  · refine ⟨⟨ha, hx.1.le⟩, ?_⟩
    intro y hy
    apply le_of_not_gt
    intro hay
    exact Set.disjoint_left.mp hd ⟨hay, hy.2.trans_lt hx.2⟩ hy.1
  · refine ⟨⟨hb, hx.2.le⟩, ?_⟩
    intro y hy
    apply le_of_not_gt
    intro hyb
    exact Set.disjoint_left.mp hd ⟨hx.1.trans_le hy.2, hyb⟩ hy.1

theorem gap_intervals_pairwise (S : Set ℝ) :
    Pairwise (Disjoint on (gapInterval (S := S))) := by
  intro g h hne
  apply Set.disjoint_left.mpr
  intro x hx hy
  have hl := (gap_cuts g hx).1.unique (gap_cuts h hy).1
  have hr := (gap_cuts g hx).2.unique (gap_cuts h hy).2
  exact hne (Subtype.ext (Prod.ext hl hr))

theorem gap_countable (S : Set ℝ) : Countable (Gap S) :=
  (gap_intervals_pairwise S).countable_of_isOpen_disjoint
    (fun _ => isOpen_Ioo) (fun g => Set.nonempty_Ioo.mpr g.property.2.2.1)

theorem exists_gap_of_cuts {S : Set ℝ} (hS : IsCompact S) {x : ℝ}
    (hx : x ∉ S) (hleft : (S ∩ Iic x).Nonempty) (hright : (S ∩ Ici x).Nonempty) :
    ∃ g : Gap S, x ∈ gapInterval g := by
  obtain ⟨a, ha⟩ := (hS.inter_right isClosed_Iic).exists_isGreatest hleft
  obtain ⟨b, hb⟩ := (hS.inter_right isClosed_Ici).exists_isLeast hright
  have hax : a < x := by
    rcases (show a ≤ x from ha.1.2).eq_or_lt with he | he
    · exact (hx (he ▸ ha.1.1)).elim
    · exact he
  have hxb : x < b := by
    rcases (show x ≤ b from hb.1.2).eq_or_lt with he | he
    · exact (hx (he.symm ▸ hb.1.1)).elim
    · exact he
  have hd : Disjoint (Ioo a b) S := by
    apply Set.disjoint_left.mpr
    intro y hy hyS
    rcases le_total y x with hyx | hxy
    · exact (not_lt_of_ge (ha.2 ⟨hyS, hyx⟩)) hy.1
    · exact (not_lt_of_ge (hb.2 ⟨hyS, hxy⟩)) hy.2
  exact ⟨⟨(a,b), ha.1.1, hb.1.1, hax.trans hxb, hd⟩, hax, hxb⟩

theorem iUnion_gap_eq_sdiff {S : Set ℝ} (hS : IsCompact S)
    {α β : ℝ} (hα : IsLeast S α) (hβ : IsGreatest S β) :
    (⋃ g : Gap S, gapInterval g) = Icc α β \ S := by
  ext x
  constructor
  · intro hx
    obtain ⟨g, hg⟩ := mem_iUnion.mp hx
    exact ⟨⟨(hα.2 g.property.1).trans hg.1.le,
      hg.2.le.trans (hβ.2 g.property.2.1)⟩,
      fun h => Set.disjoint_left.mp g.property.2.2.2 hg h⟩
  · rintro ⟨hx, hn⟩
    obtain ⟨g, hg⟩ := exists_gap_of_cuts hS hn
      ⟨α, hα.1, hx.1⟩ ⟨β, hβ.1, hx.2⟩
    exact mem_iUnion.mpr ⟨g, hg⟩

theorem disjoint_gap_union (S : Set ℝ) :
    Disjoint S (⋃ g : Gap S, gapInterval g) := by
  apply Set.disjoint_left.mpr
  intro x hx hg
  obtain ⟨g, hg⟩ := mem_iUnion.mp hg
  exact Set.disjoint_left.mp g.property.2.2.2 hg hx

theorem bounded_gap_partition {S : Set ℝ} (hS : IsCompact S)
    {α β : ℝ} (hα : IsLeast S α) (hβ : IsGreatest S β) :
    Icc α β = S ∪ ⋃ g : Gap S, gapInterval g := by
  rw [iUnion_gap_eq_sdiff hS hα hβ, union_sdiff_self]
  have hs : S ⊆ Icc α β := fun x hx => ⟨hα.2 hx, hβ.2 hx⟩
  exact (union_eq_right.mpr hs).symm

theorem compact_gap_partition {S : Set ℝ} (hS : IsCompact S) (hne : S.Nonempty) :
    Icc (sInf S) (sSup S) = S ∪ ⋃ g : Gap S, gapInterval g :=
  bounded_gap_partition hS (hS.isLeast_sInf hne) (hS.isGreatest_sSup hne)

end ABCFlow.CompactRealGaps

