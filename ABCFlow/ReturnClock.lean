/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnFlowGap
import ABCFlow.FirstReturnChain

/-!
The successive N0 hit times of an actual return horseshoe. The clock
exhausts every nonnegative physical time and records exactly all N0 hits.
Symbol-dependent upper roofs bound its sums without replacing them by a
constant maximum roof.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnHorseshoe

open Set

noncomputable def returnClock (S : ReturnHorseshoe) (x : S.invariantSet) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, S.returnTime ((S.returnMap^[i]) x)

@[simp] theorem returnClock_zero (S : ReturnHorseshoe) (x : S.invariantSet) :
    S.returnClock x 0 = 0 := by simp [returnClock]

theorem returnClock_succ (S : ReturnHorseshoe) (x : S.invariantSet) (n : ℕ) :
    S.returnClock x (n + 1) = S.returnClock x n + S.returnTime ((S.returnMap^[n]) x) := by
  simp only [returnClock, Finset.sum_range_succ]

theorem returnClock_continuous (S : ReturnHorseshoe) (n : ℕ) :
    Continuous (fun x => S.returnClock x n) := by
  apply continuous_finsetSum
  intro i _
  exact S.continuous_returnTime.comp (S.returnMap.continuous.iterate i)

theorem returnClock_flow (S : ReturnHorseshoe) (x : S.invariantSet) (n : ℕ) :
    torusFlow (S.returnClock x n) x = ((S.returnMap^[n]) x : Torus) := by
  have h := FirstReturnChain.flow_sum n
    (fun i => ((S.returnMap^[i]) x : Torus))
    (fun i => S.returnTime ((S.returnMap^[i]) x)) (fun i _ => by
      rw [← S.returnMap_eq_flow, Function.iterate_succ_apply'])
  simpa only [returnClock, Function.iterate_zero, id_eq] using h

theorem returnClock_strictMono (S : ReturnHorseshoe) (x : S.invariantSet) :
    StrictMono (S.returnClock x) := by
  apply strictMono_nat_of_lt_succ
  intro n
  rw [S.returnClock_succ]
  exact lt_add_of_pos_right _ (S.firstReturn _).1

theorem returnClock_lower (S : ReturnHorseshoe) {r : ℝ}
    (hr : ∀ x, r ≤ S.returnTime x) (x : S.invariantSet) (n : ℕ) :
    n * r ≤ S.returnClock x n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [S.returnClock_succ, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    exact add_le_add ih (hr _)

theorem returnClock_gap (S : ReturnHorseshoe) {r : ℝ}
    (hr : ∀ x, r ≤ S.returnTime x) (x : S.invariantSet) {n m : ℕ} (hnm : n < m) :
    r ≤ S.returnClock x m - S.returnClock x n := by
  have hm := (S.returnClock_strictMono x).monotone (Nat.succ_le_iff.mpr hnm)
  rw [S.returnClock_succ] at hm
  linarith [hr ((S.returnMap^[n]) x)]

/-- Every nonnegative physical time belongs to one unique interval between
consecutive actual returns. There is no finite accumulation of returns. -/
theorem exists_returnClock_interval (S : ReturnHorseshoe) (x : S.invariantSet)
    {t : ℝ} (ht : 0 ≤ t) :
    ∃ n : ℕ, S.returnClock x n ≤ t ∧ t < S.returnClock x (n + 1) := by
  obtain ⟨r, R, hr, hbound⟩ := S.returnTime_uniform_bounds
  obtain ⟨N, hN⟩ := exists_nat_gt (t / r)
  have hlarge : ∃ k : ℕ, t < S.returnClock x k :=
    ⟨N, ((div_lt_iff₀ hr).mp hN).trans_le (S.returnClock_lower (fun y => (hbound y).1) x N)⟩
  have hpos : 0 < Nat.find hlarge := by
    by_contra h
    have he : Nat.find hlarge = 0 := by omega
    have hh := Nat.find_spec hlarge
    rw [he, S.returnClock_zero] at hh
    linarith
  refine ⟨Nat.find hlarge - 1, ?_, ?_⟩
  · exact le_of_not_gt (Nat.find_min hlarge (by omega))
  · simpa only [Nat.sub_add_cancel (show 1 ≤ Nat.find hlarge by omega)] using Nat.find_spec hlarge

theorem returnClock_interval_unique (S : ReturnHorseshoe) (x : S.invariantSet)
    {t : ℝ} {n m : ℕ}
    (hn : S.returnClock x n ≤ t ∧ t < S.returnClock x (n + 1))
    (hm : S.returnClock x m ≤ t ∧ t < S.returnClock x (m + 1)) : n = m := by
  have hs := (S.returnClock_strictMono x).monotone
  rcases lt_trichotomy n m with h | h | h
  · have hh := hs (Nat.succ_le_iff.mpr h)
    linarith [hn.2, hm.1]
  · exact h
  · have hh := hs (Nat.succ_le_iff.mpr h)
    linarith [hm.2, hn.1]

theorem flow_returnClock_phase (S : ReturnHorseshoe) (x : S.invariantSet) (n : ℕ) (t : ℝ) :
    torusFlow t x = torusFlow (t - S.returnClock x n) ((S.returnMap^[n]) x : Torus) := by
  rw [← S.returnClock_flow, ← Flow.map_add, sub_add_cancel]

theorem flow_mem_N0_iff (S : ReturnHorseshoe) (x : S.invariantSet) {t : ℝ} (ht : 0 ≤ t) :
    torusFlow t x ∈ N0 ↔ ∃ n : ℕ, t = S.returnClock x n := by
  constructor
  · intro hN
    obtain ⟨n, hn, hn'⟩ := S.exists_returnClock_interval x ht
    by_cases he : t = S.returnClock x n
    · exact ⟨n, he⟩
    · have hphase : t - S.returnClock x n ∈ Ioo 0 (S.returnTime ((S.returnMap^[n]) x)) := by
        rw [S.returnClock_succ] at hn'
        have hlt : S.returnClock x n < t := lt_of_le_of_ne hn (Ne.symm he)
        constructor <;> linarith
      exact False.elim ((S.firstReturn ((S.returnMap^[n]) x)).2.2 _ hphase
        (by rwa [← S.flow_returnClock_phase]))
  · rintro ⟨n, rfl⟩
    rw [S.returnClock_flow]
    exact S.subset_N0 ((S.returnMap^[n]) x).property

theorem code_return_iterate (S : ReturnHorseshoe) (x : S.invariantSet) (n : ℕ) :
    S.code ((S.returnMap^[n]) x) 0 = S.code x (n : ℤ) := by
  have h := congrFun (S.semiconjugacy.iterate_right n x) 0
  simpa only [ShiftEntropy.shift_iterate, zero_add] using h

theorem returnClock_le_symbol_sum (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) (x : S.invariantSet) (n : ℕ) :
    S.returnClock x n ≤ ∑ i ∈ Finset.range n, upper (S.code x (i : ℤ)) := by
  apply Finset.sum_le_sum
  intro i _
  simpa only [S.code_return_iterate] using hupper ((S.returnMap^[i]) x)

theorem returnClock_nonneg (S : ReturnHorseshoe) (x : S.invariantSet) (n : ℕ) :
    0 ≤ S.returnClock x n := by
  simpa only [S.returnClock_zero] using (S.returnClock_strictMono x).monotone (Nat.zero_le n)

/-- Any orbit point sufficiently close to N0 occurs near an actual return
time. The distance is uniform over the horseshoe and all nonnegative times. -/
theorem exists_near_returnClock (S : ReturnHorseshoe) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : S.invariantSet, ∀ t ≥ 0, ∀ y ∈ N0,
      dist (torusFlow t x) y < δ → ∃ n : ℕ, |t - S.returnClock x n| < ε := by
  obtain ⟨δ, hδ, hphase⟩ := S.exists_phase_control hε
  refine ⟨δ, hδ, ?_⟩
  intro x t ht y hy hd
  obtain ⟨n, hn, hn'⟩ := S.exists_returnClock_interval x ht
  have hh := hphase ((S.returnMap^[n]) x) (t - S.returnClock x n) y hy
    (by rwa [← S.flow_returnClock_phase])
  rcases hh with h | h
  · exact ⟨n, by rwa [abs_of_nonneg (sub_nonneg.mpr hn)]⟩
  · refine ⟨n + 1, ?_⟩
    rw [abs_of_nonpos (sub_nonpos.mpr hn'.le), S.returnClock_succ]
    linarith

theorem near_returnClock_unique (S : ReturnHorseshoe) {ε r : ℝ}
    (hr : ∀ x, r ≤ S.returnTime x) (hsep : 2 * ε < r) (x : S.invariantSet)
    {t : ℝ} {n m : ℕ} (hn : |t - S.returnClock x n| < ε)
    (hm : |t - S.returnClock x m| < ε) : n = m := by
  have hn' := abs_lt.mp hn
  have hm' := abs_lt.mp hm
  rcases lt_trichotomy n m with h | h | h
  · linarith [S.returnClock_gap hr x h]
  · exact h
  · linarith [S.returnClock_gap hr x h]

end ABCFlow.ReturnHorseshoe
