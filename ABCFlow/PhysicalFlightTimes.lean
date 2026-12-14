/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalReturnProducts

/-! The actual return times form a uniformly separated, unbounded sequence.
Every nonnegative physical time has one unambiguous half-open return interval.
-/
set_option autoImplicit false
namespace ABCFlow.PhysicalReturnCocycle
open CertifiedHyperbolicCocycle
open EntropyConstants

/-- Bounds on each actual individual flight, in physical time units. -/
theorem time_bounds_certified (x : Base) : 8 ≤ time x ∧ time x ≤ tauPlus := by
  simpa only [flightTime, Nat.cast_one, one_mul, add_zero] using flightTime_bounds 1 x

theorem flightTime_succ_right (n : ℕ) (x : Base) :
    flightTime (n + 1) x = flightTime n x + time (baseMap^[n] x) := by
  induction n generalizing x with
  | zero => simp [flightTime]
  | succ n ih =>
    change time x + flightTime (n + 1) (baseMap x) =
      (time x + flightTime n (baseMap x)) + time (baseMap^[n + 1] x)
    rw [ih, Function.iterate_succ_apply]
    ring

theorem flightTime_strictMono (x : Base) : StrictMono fun n => flightTime n x := by
  apply strictMono_nat_of_lt_succ
  intro n
  rw [flightTime_succ_right]
  have hh := (time_bounds_certified (baseMap^[n] x)).1
  linarith

theorem exists_later_flight (x : Base) (t : ℝ) : ∃ n : ℕ, t < flightTime n x := by
  obtain ⟨n, hn⟩ := exists_nat_gt (t / 8)
  refine ⟨n, ?_⟩
  have hn' : t < (n : ℝ) * 8 := (div_lt_iff₀ (by norm_num : (0 : ℝ) < 8)).mp hn
  exact hn'.trans_le (flightTime_bounds n x).1

/-- Half-open intervals avoid duplicate choices exactly at a return time. -/
theorem exists_unique_flight_index (x : Base) {t : ℝ} (ht : 0 ≤ t) :
    ∃! n : ℕ, flightTime n x ≤ t ∧ t < flightTime (n + 1) x := by
  classical
  let h := exists_later_flight x t
  let k := Nat.find h
  have hk0 : 0 < k := by
    by_contra hn
    have hk : k = 0 := Nat.eq_zero_of_not_pos hn
    have hh : t < flightTime k x := Nat.find_spec h
    rw [hk] at hh
    change t < 0 at hh
    linarith
  let n := k - 1
  have hnk : n + 1 = k := Nat.sub_add_cancel hk0
  have hnlow : flightTime n x ≤ t := by
    apply le_of_not_gt
    exact Nat.find_min h (show n < k by dsimp [n]; omega)
  have hnhigh : t < flightTime (n + 1) x := by
    rw [hnk]
    exact Nat.find_spec h
  refine ⟨n, ⟨hnlow, hnhigh⟩, ?_⟩
  intro m hm
  rcases lt_trichotomy m n with hmn | hmn | hnm
  · have hh := (flightTime_strictMono x).monotone (Nat.succ_le_of_lt hmn)
    linarith [hm.2]
  · exact hmn
  · have hh := (flightTime_strictMono x).monotone (Nat.succ_le_of_lt hnm)
    linarith [hm.1]

/-- The leftover flight is uniformly bounded, and the index has the lower
bound needed to convert per-return contraction to physical-time contraction. -/
theorem flight_remainder_bounds (x : Base) {t : ℝ} {n : ℕ}
    (hn : flightTime n x ≤ t ∧ t < flightTime (n + 1) x) :
    0 ≤ t - flightTime n x ∧ t - flightTime n x ≤ tauPlus ∧
      t / tauPlus - 1 ≤ n := by
  have hnext := (flightTime_bounds (n + 1) x).2
  have htime := (time_bounds_certified (baseMap^[n] x)).2
  have hs := hn.2
  rw [flightTime_succ_right] at hs
  have hratio : t / tauPlus < (n : ℝ) + 1 := by
    apply (div_lt_iff₀ tauPlus_pos).mpr
    simpa only [Nat.cast_add, Nat.cast_one] using hn.2.trans_le hnext
  exact ⟨sub_nonneg.mpr hn.1, by linarith, by linarith⟩

end ABCFlow.PhysicalReturnCocycle
