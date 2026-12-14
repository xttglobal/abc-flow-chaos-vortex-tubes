/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlanarCrossing
import Mathlib.Topology.Compactness.Compact

/-!
Finite and two-sided itineraries from the rectangular covering inequalities.
Each induction step restricts and reparametrizes every previous path, so
all earlier orbit constraints remain valid on the newly selected subpath.
-/

set_option autoImplicit false

namespace ABCFlow.PlanarCrossing

open Set

/-- A relation can transport every crossing path through a parameter
restriction. Relations allow several physical section legs to form one
symbolic return without extending that composed map outside its domain. -/
def CrossesRelation (R : Plane → Plane → Prop) : Prop :=
  ∀ p : CrossingPath, ∃ q : CrossingPath, ∃ ρ : ℝ → ℝ, Continuous ρ ∧
    MapsTo ρ parameterInterval parameterInterval ∧
    ∀ t ∈ parameterInterval, R (p.point (ρ t)) (q.point t)

theorem Covers.crossesRelation {f : Plane → Plane} (h : Covers f) :
    CrossesRelation (fun x y => f x = y) := by
  intro p
  obtain ⟨q, ρ, hρ, hmem, hq⟩ := h.lift p
  exact ⟨q, ρ, hρ, hmem, fun t _ => (hq t).symm⟩

def compose (R S : Plane → Plane → Prop) (x z : Plane) : Prop :=
  ∃ y ∈ HSet.square, R x y ∧ S y z

theorem CrossesRelation.comp {R S : Plane → Plane → Prop}
    (hR : CrossesRelation R) (hS : CrossesRelation S) : CrossesRelation (compose R S) := by
  intro p
  obtain ⟨q, ρ, hρ, hρmem, hq⟩ := hR p
  obtain ⟨q', σ, hσ, hσmem, hq'⟩ := hS q
  refine ⟨q', ρ ∘ σ, hρ.comp hσ, hρmem.comp hσmem, ?_⟩
  intro t ht
  exact ⟨q.point (σ t), q.mem (hσmem ht), hq (σ t) (hσmem ht), hq' t ht⟩

theorem crossesRelation_eq : CrossesRelation (fun x y : Plane => x = y) := by
  intro p
  exact ⟨p, id, continuous_id, mapsTo_id _, fun _ _ => rfl⟩

theorem exists_relation_paths (R : ℕ → Plane → Plane → Prop) (n : ℕ)
    (h : ∀ i < n, CrossesRelation (R i)) :
    ∃ p : ℕ → ℝ → Plane,
      (∀ i ≤ n, ContinuousOn (p i) parameterInterval) ∧
      (∀ i ≤ n, MapsTo (p i) parameterInterval HSet.square) ∧
      (∀ i < n, ∀ t ∈ parameterInterval, R i (p i t) (p (i + 1) t)) ∧
      p n 0 0 = -1 ∧ p n 1 0 = 1 := by
  induction n with
  | zero =>
    exact ⟨fun _ => initialPath.point, fun _ _ => initialPath.continuous,
      fun _ _ => initialPath.mem, by intro i hi; omega, initialPath.left, initialPath.right⟩
  | succ n ih =>
    obtain ⟨p, hp, hmem, hlink, hleft, hright⟩ := ih (fun i hi => h i (by omega))
    let last : CrossingPath := ⟨p n, hp n le_rfl, hmem n le_rfl, hleft, hright⟩
    obtain ⟨q, ρ, hρ, hρmem, hq⟩ := h n (by omega) last
    let p' : ℕ → ℝ → Plane := fun i t => if i = n + 1 then q.point t else p i (ρ t)
    refine ⟨p', ?_, ?_, ?_, ?_, ?_⟩
    · intro i hi
      by_cases hin : i = n + 1
      · simpa only [p', hin, if_true] using q.continuous
      · simpa only [p', hin, if_false, Function.comp_def] using!
          (hp i (by omega)).comp hρ.continuousOn hρmem
    · intro i hi t ht
      by_cases hin : i = n + 1
      · simpa only [p', hin, if_true] using q.mem ht
      · simpa only [p', hin, if_false] using hmem i (by omega) (hρmem ht)
    · intro i hi t ht
      by_cases hin : i = n
      · subst i
        simpa only [p', Nat.ne_add_one n, if_false, if_true, last] using hq t ht
      · have hi0 : i ≠ n + 1 := by omega
        have hi1 : i + 1 ≠ n + 1 := by omega
        simpa only [p', hi0, hi1, if_false] using hlink i (by omega) (ρ t) (hρmem ht)
    · simpa only [p', if_true] using q.left
    · simpa only [p', if_true] using q.right

/-- Every finite sequence of crossing relations has an orbit segment
entirely in the section squares. -/
theorem exists_relation_segment (R : ℕ → Plane → Plane → Prop) (n : ℕ)
    (h : ∀ i < n, CrossesRelation (R i)) :
    ∃ x : ℕ → Plane, (∀ i ≤ n, x i ∈ HSet.square) ∧
      ∀ i < n, R i (x i) (x (i + 1)) := by
  obtain ⟨p, _, hmem, hlink, _, _⟩ := exists_relation_paths R n h
  have h0 : (0 : ℝ) ∈ parameterInterval := by constructor <;> norm_num
  exact ⟨fun i => p i 0, fun i hi => hmem i hi h0,
    fun i hi => hlink i hi 0 h0⟩

/-- Finite constraints can be centered at any integer, including negative
times. Values outside the finite segment are filled by the square origin. -/
theorem exists_relation_constraints (R : ℤ → Plane → Plane → Prop)
    (h : ∀ i, CrossesRelation (R i))
    (s : Finset ℤ) :
    ∃ x : ℤ → HSet.square, ∀ i ∈ s, R i (x i) (x (i + 1)) := by
  classical
  let m : ℕ := s.sup Int.natAbs
  have hbound : ∀ i ∈ s, -(m : ℤ) ≤ i ∧ i ≤ m := by
    intro i hi
    have hi' : i.natAbs ≤ m := Finset.le_sup (f := Int.natAbs) hi
    have hl : -(i.natAbs : ℤ) ≤ i := by
      have hn : -i ≤ ((-i).natAbs : ℤ) := Int.le_natAbs
      simpa only [Int.natAbs_neg, neg_neg] using (neg_le_neg hn)
    have hu : i ≤ (i.natAbs : ℤ) := Int.le_natAbs
    exact ⟨by omega, by omega⟩
  obtain ⟨p, hmem, hlink⟩ := exists_relation_segment
    (fun j => R ((j : ℤ) - m)) (2 * m + 1) (fun j _ => h _)
  let z : HSet.square := ⟨0, by constructor <;> intro i <;> norm_num⟩
  let x : ℤ → HSet.square := fun i =>
    if hi : 0 ≤ i + m ∧ (i + m).toNat ≤ 2 * m + 1 then
      ⟨p (i + m).toNat, hmem _ hi.2⟩ else z
  refine ⟨x, ?_⟩
  intro i hi
  have hb := hbound i hi
  have hnonneg : 0 ≤ i + m := by omega
  have hi0 : 0 ≤ i + m ∧ (i + m).toNat ≤ 2 * m + 1 := by omega
  have hi1 : 0 ≤ i + 1 + m ∧ (i + 1 + m).toNat ≤ 2 * m + 1 := by omega
  have hindex : ((i + m).toNat : ℤ) - m = i := by omega
  have hnext : (i + 1 + m).toNat = (i + m).toNat + 1 := by omega
  simpa only [x, dif_pos hi0, dif_pos hi1, hindex, hnext] using
    hlink (i + m).toNat (by omega)

/-- All integer-indexed covering constraints are realized simultaneously.
The compactness step uses the actual continuous maps on the closed square. -/
theorem exists_relation_orbit (R : ℤ → Plane → Plane → Prop)
    (h : ∀ i, CrossesRelation (R i))
    (hclosed : ∀ i, IsClosed {p : HSet.square × HSet.square | R i p.1 p.2}) :
    ∃ x : ℤ → HSet.square, ∀ i, R i (x i) (x (i + 1)) := by
  letI : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
  let D : ℤ → Set (ℤ → HSet.square) := fun i =>
    {x | R i (x i) (x (i + 1))}
  have hD : ∀ i, IsClosed (D i) := by
    intro i
    have he : Continuous (fun x : ℤ → HSet.square => (x i, x (i + 1))) :=
      (continuous_apply i).prodMk (continuous_apply (i + 1))
    exact (hclosed i).preimage he
  obtain ⟨x, _, hx⟩ := isCompact_univ.inter_iInter_nonempty D hD (fun s => by
    obtain ⟨x, hx⟩ := exists_relation_constraints R h s
    exact ⟨x, mem_univ _, by simpa only [D, mem_iInter, mem_setOf_eq] using hx⟩)
  exact ⟨x, mem_iInter.mp hx⟩

theorem exists_finite_itinerary (f : ℕ → Plane → Plane) (n : ℕ)
    (h : ∀ i < n, Covers (f i)) :
    ∃ x : ℕ → Plane, (∀ i ≤ n, x i ∈ HSet.square) ∧
      ∀ i < n, f i (x i) = x (i + 1) :=
  exists_relation_segment (fun i x y => f i x = y) n (fun i hi => (h i hi).crossesRelation)

theorem exists_full_itinerary (f : ℤ → Plane → Plane) (h : ∀ i, Covers (f i)) :
    ∃ x : ℤ → HSet.square, ∀ i, f i (x i) = (x (i + 1) : Plane) := by
  apply exists_relation_orbit (fun i x y => f i x = y) (fun i => (h i).crossesRelation)
  intro i
  have hf : Continuous (fun u : HSet.square => f i u) :=
    continuousOn_iff_continuous_restrict.mp (h i).1
  exact isClosed_eq (hf.comp continuous_fst) (continuous_subtype_val.comp continuous_snd)

end ABCFlow.PlanarCrossing
