/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SectionLegData

/-!
Compact parameters for the self-return and the eight-leg return branch.
All intermediate coordinates are retained, and deterministic leg equations
make the initial coordinate injective on each branch parameter space.
-/

set_option autoImplicit false

namespace ABCFlow.SectionLegData

open Set

local instance : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc

abbrev Short (L : SectionLegData) : Type :=
  {p : HSet.square × HSet.square // L.map 0 p.1 = (p.2 : Plane)}

abbrev Long (L : SectionLegData) : Type :=
  {p : Fin 9 → HSet.square // ∀ i : Fin 8,
    L.map ⟨i.val + 1, by omega⟩ (p i.castSucc) = (p i.succ : Plane)}

theorem short_closed (L : SectionLegData) :
    IsClosed {p : HSet.square × HSet.square | L.map 0 p.1 = (p.2 : Plane)} :=
  isClosed_eq ((L.map_continuous 0).comp continuous_fst)
    (continuous_subtype_val.comp continuous_snd)

instance short_compact (L : SectionLegData) : CompactSpace L.Short :=
  isCompact_iff_compactSpace.mp L.short_closed.isCompact

theorem long_closed (L : SectionLegData) :
    IsClosed {p : Fin 9 → HSet.square | ∀ i : Fin 8,
      L.map ⟨i.val + 1, by omega⟩ (p i.castSucc) = (p i.succ : Plane)} := by
  have he : {p : Fin 9 → HSet.square | ∀ i : Fin 8,
      L.map ⟨i.val + 1, by omega⟩ (p i.castSucc) = (p i.succ : Plane)} =
      ⋂ i : Fin 8, {p : Fin 9 → HSet.square |
        L.map ⟨i.val + 1, by omega⟩ (p i.castSucc) = (p i.succ : Plane)} := by
    ext p
    simp
  rw [he]
  apply isClosed_iInter
  intro i
  exact isClosed_eq ((L.map_continuous _).comp (continuous_apply i.castSucc))
    (continuous_subtype_val.comp (continuous_apply i.succ))

instance long_compact (L : SectionLegData) : CompactSpace L.Long :=
  isCompact_iff_compactSpace.mp L.long_closed.isCompact

theorem short_initial_injective (L : SectionLegData) :
    Function.Injective (fun p : L.Short => p.val.1) := by
  intro p q h
  apply Subtype.ext
  apply Prod.ext h
  apply Subtype.ext
  exact p.property.symm.trans ((congrArg (L.map 0) (congrArg Subtype.val h)).trans q.property)

theorem long_initial_injective (L : SectionLegData) :
    Function.Injective (fun p : L.Long => p.val 0) := by
  intro p q h
  apply Subtype.ext
  funext i
  induction i using Fin.induction with
  | zero => exact h
  | succ i ih =>
    apply Subtype.ext
    exact (p.property i).symm.trans
      ((congrArg (L.map ⟨i.val + 1, by omega⟩) (congrArg Subtype.val ih)).trans (q.property i))

def longCoordinate {L : SectionLegData} (p : L.Long) (i : ℕ) : HSet.square :=
  p.val ⟨i % 9, Nat.mod_lt _ (by norm_num)⟩

theorem longCoordinate_eq {L : SectionLegData} (p : L.Long) (i : ℕ) (hi : i < 9) :
    longCoordinate p i = p.val ⟨i, hi⟩ := by
  simp only [longCoordinate, Nat.mod_eq_of_lt hi]

theorem longCoordinate_continuous (L : SectionLegData) (i : ℕ) :
    Continuous (fun p : L.Long => longCoordinate p i) :=
  (continuous_apply _).comp continuous_subtype_val

theorem long_link {L : SectionLegData} (p : L.Long) (i : ℕ) (hi : i < 8) :
    L.map ⟨i + 1, by omega⟩ (longCoordinate p i) = (longCoordinate p (i + 1) : Plane) := by
  rw [longCoordinate_eq p i (by omega), longCoordinate_eq p (i + 1) (by omega)]
  exact p.property ⟨i, hi⟩

def shortOf (L : SectionLegData) {u v : Plane} (hu : u ∈ HSet.square) (hv : v ∈ HSet.square)
    (h : L.map 0 u = v) : L.Short := ⟨(⟨u, hu⟩, ⟨v, hv⟩), h⟩

def longOf (L : SectionLegData) (p : ℕ → Plane) (hmem : ∀ i ≤ 8, p i ∈ HSet.square)
    (hlink : ∀ i (hi : i < 8), L.map ⟨i + 1, by omega⟩ (p i) = p (i + 1)) : L.Long :=
  ⟨fun i => ⟨p i.val, hmem i.val (by omega)⟩, fun i => hlink i.val i.isLt⟩

theorem longOf_coordinate (L : SectionLegData) (p : ℕ → Plane)
    (hmem : ∀ i ≤ 8, p i ∈ HSet.square)
    (hlink : ∀ i (hi : i < 8), L.map ⟨i + 1, by omega⟩ (p i) = p (i + 1))
    (i : ℕ) (hi : i < 9) :
    (longCoordinate (L.longOf p hmem hlink) i : Plane) = p i := by
  rw [longCoordinate_eq _ _ hi]
  rfl

end ABCFlow.SectionLegData
