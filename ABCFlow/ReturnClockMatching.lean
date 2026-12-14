/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnClock

/-!
Two orbit segments that remain close in physical time have matching return
indices. Uniform positive gaps rule out skipped or extra returns; the
matching error is measured in the original physical clock.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnClockMatching

theorem match_of_gaps (a b : ℕ → ℝ) (ha0 : a 0 = 0) (hb0 : b 0 = 0)
    {ε r T : ℝ} (hε : 0 < ε) (hsep : 2 * ε < r)
    (ha : ∀ n, a n + r ≤ a (n + 1)) (hb : ∀ n, b n + r ≤ b (n + 1))
    (hforward : ∀ n, a n ≤ T → ∃ m, |a n - b m| < ε)
    (hbackward : ∀ m, b m ≤ T → ∃ n, |b m - a n| < ε) :
    ∀ n, a n ≤ T - ε → |a n - b n| < ε := by
  have hr : 0 < r := by linarith
  have hsa : StrictMono a := strictMono_nat_of_lt_succ fun n =>
    (lt_add_of_pos_right (a n) hr).trans_le (ha n)
  have hsb : StrictMono b := strictMono_nat_of_lt_succ fun n =>
    (lt_add_of_pos_right (b n) hr).trans_le (hb n)
  intro n
  induction n with
  | zero => intro _; simpa only [ha0, hb0, sub_self, abs_zero] using hε
  | succ n ih =>
    intro hn
    have hold := ih ((hsa.monotone (Nat.le_succ n)).trans hn)
    obtain ⟨m, hm⟩ := hforward (n + 1) (by linarith)
    have hold' := abs_lt.mp hold
    have hm' := abs_lt.mp hm
    have hnm : n < m := by
      by_contra h
      have hbmn := hsb.monotone (show m ≤ n by omega)
      linarith [ha n]
    by_cases he : m = n + 1
    · simpa only [he] using hm
    · have hnm' : n + 1 < m := by omega
      have hbmid : b (n + 1) ≤ T := by
        have hh := hsb.monotone (Nat.succ_le_iff.mpr hnm)
        linarith
      obtain ⟨k, hk⟩ := hbackward (n + 1) hbmid
      have hk' := abs_lt.mp hk
      have hbgap : b (n + 1) + r ≤ b m :=
        (hb (n + 1)).trans (hsb.monotone (Nat.succ_le_iff.mpr hnm'))
      have hlow : a n < a k := by linarith [hb n]
      have hhigh : a k < a (n + 1) := by linarith
      have hnk : n < k := hsa.lt_iff_lt.mp hlow
      have hkn : k < n + 1 := hsa.lt_iff_lt.mp hhigh
      omega

end ABCFlow.ReturnClockMatching

namespace ABCFlow.ReturnHorseshoe

open Set

theorem exists_matching_returnClocks (S : ReturnHorseshoe) {ε r : ℝ}
    (hε : 0 < ε) (hr : ∀ x, r ≤ S.returnTime x) (hsep : 2 * ε < r) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y : S.invariantSet, ∀ T : ℝ,
      (∀ t ∈ Icc 0 T, dist (torusFlow t x) (torusFlow t y) < δ) →
      ∀ n, S.returnClock x n ≤ T - ε →
        |S.returnClock x n - S.returnClock y n| < ε := by
  obtain ⟨δ, hδ, hnear⟩ := S.exists_near_returnClock hε
  refine ⟨δ, hδ, ?_⟩
  intro x y T hclose
  apply ReturnClockMatching.match_of_gaps (S.returnClock x) (S.returnClock y)
    (S.returnClock_zero x) (S.returnClock_zero y) hε hsep
  · intro n
    rw [S.returnClock_succ]
    exact add_le_add le_rfl (hr _)
  · intro n
    rw [S.returnClock_succ]
    exact add_le_add le_rfl (hr _)
  · intro n hn
    apply hnear y (S.returnClock x n) (S.returnClock_nonneg x n)
      ((S.returnMap^[n]) x) (S.subset_N0 ((S.returnMap^[n]) x).property)
    rw [← S.returnClock_flow x n, dist_comm]
    exact hclose _ ⟨S.returnClock_nonneg x n, hn⟩
  · intro n hn
    apply hnear x (S.returnClock y n) (S.returnClock_nonneg y n)
      ((S.returnMap^[n]) y) (S.subset_N0 ((S.returnMap^[n]) y).property)
    rw [← S.returnClock_flow y n]
    exact hclose _ ⟨S.returnClock_nonneg y n, hn⟩

end ABCFlow.ReturnHorseshoe
