/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturnWindow

/-!
Concatenating positive section-return legs without introducing an earlier
return to the target subset. The time at every intermediate hit is treated
explicitly, in addition to the open time intervals inside the legs.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

namespace IsFirstReturn

theorem prepend_of_subset {S N : Set Torus} {x : Torus} {s t : ℝ}
    (hNS : N ⊆ S) (hs : IsFirstReturn S x s)
    (hmid : torusFlow s x ∉ N) (ht : IsFirstReturn N (torusFlow s x) t) :
    IsFirstReturn N x (s + t) := by
  refine ⟨add_pos hs.1 ht.1, ?_, ?_⟩
  · simpa only [← Flow.map_add, add_comm t s] using ht.2.1
  · intro r hr
    rcases lt_trichotomy r s with h | h | h
    · intro hn
      exact hs.2.2 r ⟨hr.1, h⟩ (hNS hn)
    · simpa only [h] using hmid
    · have htime : r - s ∈ Ioo 0 t := by constructor <;> linarith [hr.2]
      have he : torusFlow (r - s) (torusFlow s x) = torusFlow r x := by
        rw [← Flow.map_add, sub_add_cancel]
      simpa only [he] using ht.2.2 (r - s) htime

end IsFirstReturn

namespace FirstReturnChain

theorem sum_range_head (f : ℕ → ℝ) (n : ℕ) :
    (∑ i ∈ Finset.range (n + 1), f i) = f 0 + ∑ i ∈ Finset.range n, f (i + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]
    ring

/-- The final endpoint lies in the target subset; all earlier section hits
lie outside it. Durations are added in physical time. -/
theorem firstReturn {S N : Set Torus} (hNS : N ⊆ S) {n : ℕ} (hn : 0 < n)
    (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < n, IsFirstReturn S (x i) (τ i))
    (hnext : ∀ i < n, torusFlow (τ i) (x i) = x (i + 1))
    (hmid : ∀ i, 0 < i → i < n → x i ∉ N) (hlast : x n ∈ N) :
    IsFirstReturn N (x 0) (∑ i ∈ Finset.range n, τ i) := by
  induction n generalizing x τ with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero =>
      have hr := (hleg 0 (by omega)).of_subset hNS
        (by simpa only [hnext 0 (by omega)] using hlast)
      simpa only [Nat.zero_add, Finset.sum_range_one] using hr
    | succ n =>
      have htail := ih (by omega) (fun i => x (i + 1)) (fun i => τ (i + 1))
        (fun i hi => hleg (i + 1) (by omega))
        (fun i hi => hnext (i + 1) (by omega))
        (fun i hi hn => hmid (i + 1) (by omega) (by omega)) hlast
      have hmiddle : torusFlow (τ 0) (x 0) ∉ N := by
        rw [hnext 0 (by omega)]
        exact hmid 1 (by omega) (by omega)
      have ht : IsFirstReturn N (torusFlow (τ 0) (x 0))
          (∑ i ∈ Finset.range (n + 1), τ (i + 1)) := by
        rw [hnext 0 (by omega)]
        exact htail
      rw [sum_range_head]
      exact IsFirstReturn.prepend_of_subset hNS (hleg 0 (by omega)) hmiddle ht

/-- Continuous leg durations give a continuous total return roof. The
statement does not assume a constant duration on any leg. -/
theorem totalTime_continuous {X : Type*} [TopologicalSpace X]
    (n : ℕ) (τ : ℕ → X → ℝ) (hτ : ∀ i < n, Continuous (τ i)) :
    Continuous (fun x => ∑ i ∈ Finset.range n, τ i x) := by
  apply continuous_finsetSum
  intro i hi
  exact hτ i (Finset.mem_range.mp hi)

theorem flow_sum (n : ℕ) (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hnext : ∀ i < n, torusFlow (τ i) (x i) = x (i + 1)) :
    torusFlow (∑ i ∈ Finset.range n, τ i) (x 0) = x n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have he := ih (fun i hi => hnext i (by omega))
    rw [Finset.sum_range_succ, add_comm _ (τ n), Flow.map_add, he]
    exact hnext n (by omega)

theorem totalPoint_continuous {X : Type*} [TopologicalSpace X]
    (n : ℕ) (τ : ℕ → X → ℝ) (hτ : ∀ i < n, Continuous (τ i))
    (x : X → Torus) (hx : Continuous x) :
    Continuous (fun p => torusFlow (∑ i ∈ Finset.range n, τ i p) (x p)) :=
  torusFlow.continuous (totalTime_continuous n τ hτ) hx

end FirstReturnChain
end ABCFlow
