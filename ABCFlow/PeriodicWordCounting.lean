/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicSectionWords
import ABCFlow.PeriodicSectionMultiplicity
import ABCFlow.ChartSymbolicSystem
import ABCFlow.CertifiedConsequences
import ABCFlow.SecondaryRate
import Mathlib.Combinatorics.Pigeonhole

/-! Marked closed graph words and unmarked physical streamlines. The only
geometric inputs are certified first returns and disjoint actual rectangles.
No cone enclosure or uniqueness of realization for a fixed word is assumed. -/
set_option autoImplicit false
namespace ABCFlow.PeriodicWordCounting
open Set Fin.NatCast

variable {n : ℕ} [NeZero n]

abbrev Word (n : ℕ) [NeZero n] := {w : Fin n → Fin 9 // ClosedLegWord w}

structure Realization (w : Word n) where
  point : Fin n → Torus
  time : Fin n → ℝ
  mem : ∀ j, point j ∈ (Geometry.rectangles (Geometry.source (w.val j))).carrier
  first : ∀ j, IsFirstReturn sectionPlane (point j) (time j)
  next : ∀ j, torusFlow (time j) (point j) = point (j + 1)
  bounds : ∀ j, time j ∈ Icc (Geometry.lowerTime (w.val j)) (Geometry.upperTime (w.val j))

noncomputable def realize (w : Word n) : Realization w := by
  have h := certifiedLegData.exists_physical_periodic_word w.val w.property
  let x := Classical.choose h
  let τ := Classical.choose (Classical.choose_spec h)
  have hp := Classical.choose_spec (Classical.choose_spec h)
  exact ⟨x, τ, hp.1, hp.2.1, hp.2.2.1, hp.2.2.2.1⟩

theorem Realization.point_section {w : Word n} (r : Realization w) (j : Fin n) :
    r.point j ∈ sectionPlane :=
  (Geometry.rectangles (Geometry.source (w.val j))).carrier_section (r.mem j)

theorem Realization.point_eq_of_initial_eq {w v : Word n}
    (r : Realization w) (s : Realization v) (h : r.point 0 = s.point 0) :
    ∀ j, r.point j = s.point j := by
  have hnat (k : ℕ) : r.point (k : Fin n) = s.point (k : Fin n) := by
    induction k with
    | zero => exact h
    | succ k ih =>
      have ht := (r.first (k : Fin n)).time_unique
        (ih.symm ▸ s.first (k : Fin n))
      have he : torusFlow (r.time (k : Fin n)) (r.point (k : Fin n)) =
          torusFlow (s.time (k : Fin n)) (s.point (k : Fin n)) := by rw [ht, ih]
      simpa only [r.next, s.next, Nat.cast_add, Nat.cast_one] using he
  intro j
  simpa using hnat j.val

theorem Realization.word_eq_of_initial_eq {w v : Word n}
    (r : Realization w) (s : Realization v) (h : r.point 0 = s.point 0) : w = v := by
  have hp := r.point_eq_of_initial_eq s h
  have hs (j : Fin n) : Geometry.source (w.val j) = Geometry.source (v.val j) := by
    by_contra hn
    exact Set.disjoint_left.mp (rectangles_pairwise_disjoint hn)
      (r.mem j) ((hp j).symm ▸ s.mem j)
  apply Subtype.ext
  funext j
  apply ChartSymbolicSystem.edge_determined _ _ (hs j)
  rw [w.property j, v.property j, hs]

def physicalOrbit (x : Torus) : Set Torus := Set.range (fun t : ℝ => torusFlow t x)

theorem self_mem_physicalOrbit (x : Torus) : x ∈ physicalOrbit x :=
  ⟨0, by simp⟩

noncomputable def mark (w : Word n) : Torus := (realize w).point 0

noncomputable def streamline (w : Word n) : Set Torus := physicalOrbit (mark w)

theorem mark_injective : Function.Injective (mark : Word n → Torus) :=
  fun _ _ h => (realize _).word_eq_of_initial_eq (realize _) h

theorem Realization.sectionOrbit_card_le {w : Word n} (r : Realization w) :
    (FirstReturnChain.sectionOrbit sectionPlane (r.point 0)).Finite ∧
      (FirstReturnChain.sectionOrbit sectionPlane (r.point 0)).ncard ≤ n := by
  apply FirstReturnChain.sectionOrbit_card_le (NeZero.pos n)
    (fun i => r.point (i : Fin n)) (fun i => r.time (i : Fin n))
    (fun i _ => r.first (i : Fin n))
  · intro i _
    simpa only [Nat.cast_add, Nat.cast_one] using r.next (i : Fin n)
  · simp

theorem streamline_fiber_card_le (W : Finset (Word n)) (w : Word n) :
    (W.filter (fun v => streamline v = streamline w)).card ≤ n := by
  classical
  let F := W.filter (fun v => streamline v = streamline w)
  have hsub : (F.image mark : Set Torus) ⊆
      FirstReturnChain.sectionOrbit sectionPlane (mark w) := by
    intro x hx
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hx
    have he := (Finset.mem_filter.mp hv).2
    refine ⟨(realize v).point_section 0, ?_⟩
    have hm := self_mem_physicalOrbit (mark v)
    change mark v ∈ streamline v at hm
    rw [he] at hm
    exact hm
  have h := (realize w).sectionOrbit_card_le
  have hc := Set.ncard_le_ncard hsub h.1
  rw [Set.ncard_coe_finset, Finset.card_image_of_injective _ mark_injective] at hc
  exact hc.trans h.2

/-- At least #W/n geometrically distinct actual physical streamlines are
realized by any finite collection W of distinct based closed n-leg words. -/
theorem card_words_le_streamlines_mul (W : Finset (Word n)) :
    W.card ≤ (W.image streamline).card * n := by
  classical
  by_contra h
  obtain ⟨o, ho, hh⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (fun w hw => Finset.mem_image.mpr ⟨w, hw, rfl⟩) (lt_of_not_ge h)
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp ho
  exact Nat.not_lt_of_ge (streamline_fiber_card_le W w) hh

theorem Realization.periodic {w : Word n} (r : Realization w) :
    0 < ∑ i ∈ Finset.range n, r.time (i : Fin n) ∧
      torusFlow (∑ i ∈ Finset.range n, r.time (i : Fin n)) (r.point 0) = r.point 0 ∧
      ∃ t : ℝ, torusFlow t (r.point 0) ≠ r.point 0 := by
  refine ⟨FirstReturnChain.totalTime_pos (NeZero.pos n)
    (fun i => r.point (i : Fin n)) (fun i => r.time (i : Fin n))
    (fun i _ => r.first (i : Fin n)), ?_, ?_⟩
  · have h := FirstReturnChain.flow_sum n (fun i => r.point (i : Fin n))
      (fun i => r.time (i : Fin n))
      (fun i _ => by simpa only [Nat.cast_add, Nat.cast_one] using r.next (i : Fin n))
    simpa using h
  · refine ⟨r.time 0 / 2, ?_⟩
    intro h
    apply (r.first 0).2.2 (r.time 0 / 2) (by constructor <;> linarith [(r.first 0).1])
    rw [h]
    exact r.point_section 0

theorem Realization.period_le {w : Word n} (r : Realization w) :
    (∑ i ∈ Finset.range n, r.time (i : Fin n)) ≤ n * EntropyConstants.tauPlus := by
  calc
    _ ≤ ∑ _i ∈ Finset.range n, EntropyConstants.tauPlus := by
      apply Finset.sum_le_sum
      intro i _
      exact (r.bounds (i : Fin n)).2.trans (EntropyConstants.upperTime_le_tauPlus _)
    _ = _ := by simp

/-- Nonstationary unmarked physical orbit with a positive period at most T.
The period may be a multiple of its least period. -/
def IsPeriodicStreamline (T : ℝ) (o : Set Torus) : Prop :=
  ∃ x : Torus, ∃ t : ℝ, 0 < t ∧ t ≤ T ∧ torusFlow t x = x ∧
    (∃ s : ℝ, torusFlow s x ≠ x) ∧ o = physicalOrbit x

theorem streamline_periodic (w : Word n) :
    IsPeriodicStreamline (n * EntropyConstants.tauPlus) (streamline w) := by
  obtain ⟨hpos, hfix, hnonstat⟩ := (realize w).periodic
  exact ⟨mark w, _, hpos, (realize w).period_le, hfix, hnonstat, rfl⟩

end ABCFlow.PeriodicWordCounting
