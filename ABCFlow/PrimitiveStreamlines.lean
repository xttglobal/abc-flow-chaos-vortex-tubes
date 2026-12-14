/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicWordCounting

/-! Primitive cyclic itineraries determine distinct unmarked streamlines.
This concerns actual first section returns; no injective symbolic factor is
assumed. A realization can be nonunique for a fixed primitive word. -/
set_option autoImplicit false
namespace ABCFlow.PeriodicWordCounting
open Set Fin.NatCast

variable {n : ℕ} [NeZero n]

def rotateWord (w : Word n) (k : Fin n) : Word n :=
  ⟨fun j => w.val (j + k), fun j => by
    simpa only [add_assoc, add_comm, add_left_comm] using w.property (j + k)⟩

def Realization.rotate {w : Word n} (r : Realization w) (k : Fin n) :
    Realization (rotateWord w k) where
  point j := r.point (j + k)
  time j := r.time (j + k)
  mem j := r.mem (j + k)
  first j := r.first (j + k)
  next j := by simpa only [add_assoc, add_comm, add_left_comm] using r.next (j + k)
  bounds j := r.bounds (j + k)

def Primitive (w : Word n) : Prop := ∀ k : Fin n, rotateWord w k = w → k = 0

theorem Realization.word_rotate_of_point_eq {w v : Word n}
    (r : Realization w) (s : Realization v) (k : Fin n) (h : r.point k = s.point 0) :
    rotateWord w k = v :=
  (r.rotate k).word_eq_of_initial_eq s (by simpa only [Realization.rotate, zero_add] using h)

theorem Realization.point_injective_of_primitive {w : Word n}
    (r : Realization w) (hw : Primitive w) : Function.Injective r.point := by
  intro i j he
  have hp := (r.rotate i).point_eq_of_initial_eq (r.rotate j)
    (by simpa only [Realization.rotate, zero_add] using he)
  have hzero : r.point (i - j) = r.point 0 := by
    simpa only [Realization.rotate, sub_eq_add_neg, add_comm, neg_add_cancel, add_neg_cancel]
      using hp (-j)
  exact sub_eq_zero.mp (hw (i - j) (r.word_rotate_of_point_eq r (i - j) hzero))

theorem Realization.point_mem_sectionOrbit {w : Word n} (r : Realization w) (j : Fin n) :
    r.point j ∈ FirstReturnChain.sectionOrbit sectionPlane (r.point 0) := by
  refine ⟨r.point_section j, ∑ i ∈ Finset.range j.val, r.time (i : Fin n), ?_⟩
  have h := FirstReturnChain.flow_sum j.val (fun i => r.point (i : Fin n))
    (fun i => r.time (i : Fin n))
    (fun i _ => by simpa only [Nat.cast_add, Nat.cast_one] using r.next (i : Fin n))
  simpa using h

theorem Realization.sectionOrbit_eq_range {w : Word n} (r : Realization w) :
    FirstReturnChain.sectionOrbit sectionPlane (r.point 0) = Set.range r.point := by
  apply Set.Subset.antisymm
  · simpa using FirstReturnChain.sectionOrbit_subset_range (NeZero.pos n)
      (fun i => r.point (i : Fin n)) (fun i => r.time (i : Fin n))
      (fun i _ => r.first (i : Fin n))
      (fun i _ => by simpa only [Nat.cast_add, Nat.cast_one] using r.next (i : Fin n))
      (by simp)
  · rintro x ⟨j, rfl⟩
    exact r.point_mem_sectionOrbit j

theorem Realization.sectionOrbit_card_eq {w : Word n} (r : Realization w)
    (hw : Primitive w) :
    (FirstReturnChain.sectionOrbit sectionPlane (r.point 0)).ncard = n := by
  rw [r.sectionOrbit_eq_range]
  simpa using Set.ncard_range_of_injective (r.point_injective_of_primitive hw)

/-- For a primitive itinerary, the sum of its actual flight times is its
least positive physical period, expressed as a first return to the singleton. -/
theorem Realization.least_period_of_primitive {w : Word n} (r : Realization w)
    (hw : Primitive w) :
    IsFirstReturn {r.point 0} (r.point 0) (∑ i ∈ Finset.range n, r.time (i : Fin n)) := by
  apply FirstReturnChain.firstReturn (Set.singleton_subset_iff.mpr (r.point_section 0))
    (NeZero.pos n) (fun i => r.point (i : Fin n)) (fun i => r.time (i : Fin n))
    (fun i _ => r.first (i : Fin n))
    (fun i _ => by simpa only [Nat.cast_add, Nat.cast_one] using r.next (i : Fin n))
  · intro i hi hin he
    have heq := r.point_injective_of_primitive hw (Set.mem_singleton_iff.mp he)
    have hv := congrArg Fin.val heq
    simp only [Fin.val_natCast, Fin.val_zero, Nat.mod_eq_of_lt hin] at hv
    omega
  · simp

theorem physicalOrbit_eq_of_mem {x y : Torus} (h : y ∈ physicalOrbit x) :
    physicalOrbit y = physicalOrbit x := by
  obtain ⟨t, rfl⟩ := h
  ext z
  constructor
  · rintro ⟨s, rfl⟩
    exact ⟨s + t, by dsimp; rw [Flow.map_add]⟩
  · rintro ⟨s, rfl⟩
    exact ⟨s - t, by dsimp; rw [← Flow.map_add, sub_add_cancel]⟩

/-- Equality of physical orbits forces equality up to cyclic rotation for
realizations of words of the same length. -/
theorem Realization.word_rotation_of_same_orbit {w v : Word n}
    (r : Realization w) (s : Realization v)
    (h : ∃ t : ℝ, torusFlow t (r.point 0) = s.point 0) :
    ∃ k : Fin n, rotateWord w k = v := by
  have hm : s.point 0 ∈ FirstReturnChain.sectionOrbit sectionPlane (r.point 0) :=
    ⟨s.point_section 0, h⟩
  rw [r.sectionOrbit_eq_range] at hm
  obtain ⟨k, hk⟩ := hm
  exact ⟨k, r.word_rotate_of_point_eq s k hk⟩

/-- Primitive words on one physical streamline have the same number of
section returns, even if they were initially given different lengths. -/
theorem Realization.primitive_length_eq_of_same_orbit {m : ℕ} [NeZero m]
    {w : Word n} {v : Word m} (r : Realization w) (s : Realization v)
    (hw : Primitive w) (hv : Primitive v)
    (h : ∃ t : ℝ, torusFlow t (r.point 0) = s.point 0) : n = m := by
  have ho := physicalOrbit_eq_of_mem h
  have he : FirstReturnChain.sectionOrbit sectionPlane (r.point 0) =
      FirstReturnChain.sectionOrbit sectionPlane (s.point 0) := by
    ext x
    change (x ∈ sectionPlane ∧ x ∈ physicalOrbit (r.point 0)) ↔
      (x ∈ sectionPlane ∧ x ∈ physicalOrbit (s.point 0))
    rw [ho]
  rw [← r.sectionOrbit_card_eq hw, ← s.sectionOrbit_card_eq hv, he]

/-- Full primitive cyclic-itinerary separation, across all positive lengths. -/
theorem Realization.primitive_classification {m : ℕ} [NeZero m]
    {w : Word n} {v : Word m} (r : Realization w) (s : Realization v)
    (hw : Primitive w) (hv : Primitive v)
    (h : ∃ t : ℝ, torusFlow t (r.point 0) = s.point 0) :
    ∃ he : n = m, ∃ k : Fin n,
      ∀ j : Fin n, w.val (j + k) = v.val (Fin.cast he j) := by
  have he := r.primitive_length_eq_of_same_orbit s hw hv h
  subst m
  obtain ⟨k, hk⟩ := r.word_rotation_of_same_orbit s h
  exact ⟨rfl, k, fun j => congrFun (congrArg Subtype.val hk) j⟩

end ABCFlow.PeriodicWordCounting

