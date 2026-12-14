/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlanarItinerary

/-!
Composition of the relations supplied by individual rectangular coverings.
Intermediate coordinates remain in the square. This models a longer
return branch without asserting that a leg maps its whole source into
the next rectangle.
-/

set_option autoImplicit false

namespace ABCFlow.PlanarCrossing

open Set

theorem CrossesRelation.mono {R S : Plane → Plane → Prop}
    (hR : CrossesRelation R) (hRS : ∀ x ∈ HSet.square, ∀ y ∈ HSet.square, R x y → S x y) :
    CrossesRelation S := by
  intro p
  obtain ⟨q, ρ, hρ, hmem, hq⟩ := hR p
  exact ⟨q, ρ, hρ, hmem, fun t ht => hRS _ (p.mem (hmem ht)) _ (q.mem ht) (hq t ht)⟩

def ClosedRelation (R : Plane → Plane → Prop) : Prop :=
  IsClosed {p : HSet.square × HSet.square | R p.1 p.2}

theorem Covers.closedRelation {f : Plane → Plane} (h : Covers f) :
    ClosedRelation (fun x y => f x = y) := by
  have hf : Continuous (fun x : HSet.square => f x) :=
    continuousOn_iff_continuous_restrict.mp h.1
  exact isClosed_eq (hf.comp continuous_fst) (continuous_subtype_val.comp continuous_snd)

theorem ClosedRelation.comp {R S : Plane → Plane → Prop}
    (hR : ClosedRelation R) (hS : ClosedRelation S) : ClosedRelation (compose R S) := by
  letI : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
  let T : Set (HSet.square × HSet.square × HSet.square) :=
    {z | R z.1 z.2.1 ∧ S z.2.1 z.2.2}
  have hT : IsClosed T := by
    have h1 : Continuous (fun z : HSet.square × HSet.square × HSet.square => (z.1, z.2.1)) :=
      continuous_fst.prodMk (continuous_fst.comp continuous_snd)
    have h2 : Continuous (fun z : HSet.square × HSet.square × HSet.square => (z.2.1, z.2.2)) :=
      (continuous_fst.comp continuous_snd).prodMk (continuous_snd.comp continuous_snd)
    exact (hR.preimage h1).inter (hS.preimage h2)
  let e : (HSet.square × HSet.square × HSet.square) → HSet.square × HSet.square :=
    fun z => (z.1, z.2.2)
  have he : Continuous e := continuous_fst.prodMk (continuous_snd.comp continuous_snd)
  have himage : e '' T = {p : HSet.square × HSet.square | compose R S p.1 p.2} := by
    ext p
    constructor
    · rintro ⟨⟨x, y, z⟩, hxyz, rfl⟩
      exact ⟨y, y.property, hxyz.1, hxyz.2⟩
    · rintro ⟨y, hy, hxy, hyz⟩
      exact ⟨⟨p.1, ⟨y, hy⟩, p.2⟩, ⟨hxy, hyz⟩, rfl⟩
  rw [ClosedRelation, ← himage]
  exact (hT.isCompact.image he).isClosed

def chain (R : ℕ → Plane → Plane → Prop) : ℕ → Plane → Plane → Prop
  | 0 => fun x y => x = y
  | n + 1 => compose (chain R n) (R n)

theorem crosses_chain (R : ℕ → Plane → Plane → Prop) (n : ℕ)
    (h : ∀ i < n, CrossesRelation (R i)) : CrossesRelation (chain R n) := by
  induction n with
  | zero => exact crossesRelation_eq
  | succ n ih => exact (ih (fun i hi => h i (by omega))).comp (h n (by omega))

theorem closed_chain (R : ℕ → Plane → Plane → Prop) (n : ℕ)
    (h : ∀ i < n, ClosedRelation (R i)) : ClosedRelation (chain R n) := by
  induction n with
  | zero =>
    exact isClosed_eq (continuous_subtype_val.comp continuous_fst)
      (continuous_subtype_val.comp continuous_snd)
  | succ n ih => exact (ih (fun i hi => h i (by omega))).comp (h n (by omega))

/-- A composed relation supplies every intermediate point of the original
itinerary, with no omission of the intermediate square constraints. -/
theorem chain_iff (R : ℕ → Plane → Plane → Prop) (n : ℕ) {x y : Plane}
    (hx : x ∈ HSet.square) (hy : y ∈ HSet.square) :
    chain R n x y ↔ ∃ p : ℕ → Plane, p 0 = x ∧ p n = y ∧
      (∀ i ≤ n, p i ∈ HSet.square) ∧ ∀ i < n, R i (p i) (p (i + 1)) := by
  induction n generalizing y with
  | zero =>
    constructor
    · intro h
      exact ⟨fun _ => x, rfl, h, fun _ _ => hx, by intro i hi; omega⟩
    · rintro ⟨p, hp0, hpn, _, _⟩
      exact hp0.symm.trans hpn
  | succ n ih =>
    constructor
    · rintro ⟨z, hz, hxz, hzy⟩
      obtain ⟨p, hp0, hpn, hmem, hlink⟩ := (ih hz).mp hxz
      let p' : ℕ → Plane := fun i => if i = n + 1 then y else p i
      refine ⟨p', by simpa [p'] using hp0, by simp [p'], ?_, ?_⟩
      · intro i hi
        by_cases hin : i = n + 1
        · simpa [p', hin] using hy
        · simpa [p', hin] using hmem i (by omega)
      · intro i hi
        by_cases hin : i = n
        · subst i
          simpa [p', hpn] using hzy
        · have hi0 : i ≠ n + 1 := by omega
          have hi1 : i + 1 ≠ n + 1 := by omega
          simpa [p', hin, hi0, hi1] using hlink i (by omega)
    · rintro ⟨p, hp0, hpn, hmem, hlink⟩
      refine ⟨p n, hmem n (by omega), (ih (hmem n (by omega))).mpr ?_, ?_⟩
      · exact ⟨p, hp0, rfl, fun i hi => hmem i (by omega), fun i hi => hlink i (by omega)⟩
      · simpa [hpn] using hlink n (by omega)

end ABCFlow.PlanarCrossing
