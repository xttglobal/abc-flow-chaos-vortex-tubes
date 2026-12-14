/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FullSectionTube

/-! Literal least-positive-physical-period versions of the localized count.
The real period-group theorem turns a positive closing time and nonstationarity
into an attained least period. No minimum-period premise is smuggled in. -/
set_option autoImplicit false
namespace ABCFlow.PeriodicWordCounting
open Set

/-- The exact least-flow-period convention used by the manuscript's N_phi(T). -/
def HasLeastFlowPeriodAtMost (T : ℝ) (o : Set Torus) : Prop :=
  ∃ x : Torus, ∃ r : ℝ, IsLeast {u : ℝ | 0 < u ∧ torusFlow u x = x} r ∧
    r ≤ T ∧ o = physicalOrbit x

theorem IsPeriodicStreamline.hasLeastFlowPeriod {T : ℝ} {o : Set Torus}
    (h : IsPeriodicStreamline T o) : HasLeastFlowPeriodAtMost T o := by
  obtain ⟨x, t, ht, hT, hp, hnonstat, ho⟩ := h
  obtain ⟨r, hr, hgroup⟩ := CoverDrift.periodGroup_positive_generator ht hp hnonstat
  have hrfix : torusFlow r x = x := by
    change r ∈ CoverDrift.periodGroup x
    rw [hgroup]
    exact AddSubgroup.subset_closure (by simp)
  have hleast (u : ℝ) (hu : 0 < u) (hup : torusFlow u x = x) : r ≤ u := by
    obtain ⟨k, hk, he⟩ := CoverDrift.positive_period_nat_multiple hr hgroup hu hup
    have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast (Nat.succ_le_of_lt hk)
    rw [he]
    nlinarith
  exact ⟨x, r, ⟨⟨hr, hrfix⟩, fun u hu => hleast u hu.1 hu.2⟩,
    (hleast t ht hp).trans hT, ho⟩

end ABCFlow.PeriodicWordCounting
namespace ABCFlow.ExponentialStreamlines
open Set
open PeriodicWordCounting EntropyConstants

/-- Exact all-T localized count with an attained least physical period <=T. -/
theorem exists_many_streamlines_with_least_period (T : ℝ) (hT : tauPlus ≤ T) :
    ∃ O : Finset (Set Torus),
      (∀ o ∈ O, HasLeastFlowPeriodAtMost T o ∧
        o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧
      tauPlus * root ^ (-8 : ℝ) * root ^ (T / tauPlus) / T ≤ O.card := by
  obtain ⟨O, hO, hc⟩ := exists_many_periodic_streamlines_in_fullSectionTube T hT
  refine ⟨O, ?_, hc⟩
  intro o ho
  exact ⟨IsPeriodicStreamline.hasLeastFlowPeriod (hO o ho).1, (hO o ho).2⟩

/-- Localized exponential growth at every rate below the certified expression,
using the literal least physical period of each counted streamline. -/
theorem eventually_exponential_least_period (r : ℝ) (hrate : r < Real.log root / tauPlus) :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, HasLeastFlowPeriodAtMost T o ∧
        o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧ Real.exp (r * T) ≤ O.card := by
  filter_upwards [eventually_exponential_streamlines_in_fullSectionTube r hrate] with T hT
  obtain ⟨O, hO, hc⟩ := hT
  exact ⟨O, fun o ho => ⟨IsPeriodicStreamline.hasLeastFlowPeriod (hO o ho).1,
    (hO o ho).2⟩, hc⟩

theorem eventually_least_period_rate_00887226 :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, HasLeastFlowPeriodAtMost T o ∧
        o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧
        Real.exp (((887226 : ℝ) / 100000000) * T) ≤ O.card :=
  eventually_exponential_least_period _ rate_secondary_gt

end ABCFlow.ExponentialStreamlines
