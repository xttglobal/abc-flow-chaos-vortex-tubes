/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FullSectionTube
import Mathlib.Dynamics.PeriodicPts.Defs

/-! Literal finite families of geometric periodic orbits of the manuscript's
section map P. This complements the physical-streamline count
and makes the section-count convention explicit in the Lean statement. -/
set_option autoImplicit false
namespace ABCFlow.PeriodicReturnCounting
open Set Finset Fin.NatCast
open PeriodicWordCounting RenewalLoopWords EntropyConstants
abbrev K := FullSectionFactor.invariantSet certifiedLegData
noncomputable abbrev P := FullSectionFactor.returnMap certifiedLegData
variable {n : ℕ} [NeZero n]

noncomputable def mark (w : Word n) : K := (realize w).fullPoint 0

noncomputable def cycle (w : Word n) : Set K := Set.range (realize w).fullPoint

theorem mark_injective : Function.Injective (mark : Word n → K) := by
  intro w v h
  exact PeriodicWordCounting.mark_injective (congrArg Subtype.val h)

theorem cycle_eq_forwardOrbit (w : Word n) :
    cycle w = Set.range (fun k : ℕ => P^[k] (mark w)) := by
  apply Set.Subset.antisymm
  · rintro x ⟨j, rfl⟩
    refine ⟨j.val, ?_⟩
    simpa [mark, P] using (realize w).iterate_return_fullPoint j.val 0
  · rintro x ⟨k, rfl⟩
    refine ⟨(k : Fin n), ?_⟩
    symm
    simpa [mark, P] using (realize w).iterate_return_fullPoint k 0

/-- A geometric periodic P-orbit with a (not necessarily least) period n.
Using the entire forward orbit as a set quotients out every cyclic marking. -/
def IsPeriodicReturnOrbit (n : ℕ) (o : Set K) : Prop :=
  ∃ x : K, P^[n] x = x ∧ o = Set.range (fun k : ℕ => P^[k] x)

theorem cycle_periodic (w : Word n) : IsPeriodicReturnOrbit n (cycle w) :=
  ⟨mark w, (realize w).return_periodic, cycle_eq_forwardOrbit w⟩

theorem cycle_fiber_card_le (W : Finset (Word n)) (w : Word n) :
    (W.filter (fun v => cycle v = cycle w)).card ≤ n := by
  classical
  let F := W.filter (fun v => cycle v = cycle w)
  have hsub : (F.image mark : Set K) ⊆ cycle w := by
    intro x hx
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hx
    have he := (Finset.mem_filter.mp hv).2
    have hm : mark v ∈ cycle v := ⟨0, rfl⟩
    rwa [he] at hm
  have hfin : (cycle w).Finite := Set.finite_range _
  have hc := Set.ncard_le_ncard hsub hfin
  rw [Set.ncard_coe_finset, Finset.card_image_of_injective _ mark_injective] at hc
  apply hc.trans
  simpa [cycle] using Set.ncard_image_le (f := (realize w).fullPoint) (s := Set.univ)

theorem card_words_le_cycles_mul (W : Finset (Word n)) :
    W.card ≤ (W.image cycle).card * n := by
  classical
  by_contra h
  obtain ⟨o, ho, hh⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (fun w hw => Finset.mem_image.mpr ⟨w, hw, rfl⟩) (lt_of_not_ge h)
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp ho
  exact Nat.not_lt_of_ge (cycle_fiber_card_le W w) hh

noncomputable def cycles (n : ℕ) [NeZero n] : Finset (Set K) := by
  classical
  exact (ExponentialStreamlines.words n).image cycle

theorem card_cycles_lower (n : ℕ) [NeZero n] :
    root ^ ((n : ℝ) - 7) / n ≤ (cycles n).card := by
  have hn : (0 : ℝ) < n := by exact_mod_cast NeZero.pos n
  have hr : 0 < root := lt_trans (by norm_num) root_gt_one
  have hc := card_words_le_cycles_mul (ExponentialStreamlines.words n)
  rw [ExponentialStreamlines.card_words] at hc
  have hreal : ((walks n).card : ℝ) ≤ (cycles n).card * (n : ℝ) := by exact_mod_cast hc
  have hbound := (card_walks_lower n).trans
    (mul_le_mul_of_nonneg_right hreal (pow_nonneg hr.le 7))
  rw [Real.rpow_sub hr, Real.rpow_natCast, Real.rpow_ofNat]
  apply (div_le_iff₀ hn).mpr
  apply (div_le_iff₀ (pow_pos hr 7)).mpr
  simpa only [mul_assoc] using hbound

/-- The exact section-count lower bound `N_P(n) ≥ λ_A^(n-7)/n` of Theorem A.2,
with geometrically distinct orbits of the specified return homeomorphism, for
every positive integer n. -/
theorem exists_many_periodic_return_orbits (n : ℕ) [NeZero n] :
    ∃ C : Finset (Set K), (∀ o ∈ C, IsPeriodicReturnOrbit n o) ∧
      root ^ ((n : ℝ) - 7) / n ≤ C.card := by
  classical
  refine ⟨cycles n, ?_, card_cycles_lower n⟩
  intro o ho
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp ho
  exact cycle_periodic w

/-- The literal least-period convention in the manuscript's N_P(n). -/
def HasLeastReturnPeriodAtMost (n : ℕ) (o : Set K) : Prop :=
  ∃ x : K, 0 < Function.minimalPeriod P x ∧ Function.minimalPeriod P x ≤ n ∧
    o = Set.range (fun k : ℕ => P^[k] x)

theorem IsPeriodicReturnOrbit.leastPeriod_le {o : Set K}
    (h : IsPeriodicReturnOrbit n o) : HasLeastReturnPeriodAtMost n o := by
  obtain ⟨x, hx, ho⟩ := h
  have hp : Function.IsPeriodicPt P n x := hx
  exact ⟨x, hp.minimalPeriod_pos (NeZero.pos n), hp.minimalPeriod_le (NeZero.pos n), ho⟩

/-- The section count of Theorem A.2, with the paper's explicit least P-period <= n
convention. -/
theorem exists_many_orbits_with_least_return_period (n : ℕ) [NeZero n] :
    ∃ C : Finset (Set K), (∀ o ∈ C, HasLeastReturnPeriodAtMost n o) ∧
      root ^ ((n : ℝ) - 7) / n ≤ C.card := by
  obtain ⟨C, hC, hc⟩ := exists_many_periodic_return_orbits n
  exact ⟨C, fun o ho => IsPeriodicReturnOrbit.leastPeriod_le (hC o ho), hc⟩

end ABCFlow.PeriodicReturnCounting

