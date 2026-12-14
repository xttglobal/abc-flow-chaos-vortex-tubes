/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ABCGoal
import ABCFlow.SharpBlockEntropy
import ABCFlow.LocalizedBlockEntropy
import ABCFlow.ReturnFlowTube
import ABCFlow.FullSectionFactor
import ABCFlow.PeriodicSectionWords
import ABCFlow.EventWordLift
import ABCFlow.ClosedWordDeck
import ABCFlow.CoverDrift

/-! Unconditional consumers for the actual certified ABC legs.
These statements include physical time and the true flow, with no unfilled
certificate, entropy-formula, or existence premise. They do not assert
injective coding, hyperbolicity, or KAM tori. -/
set_option autoImplicit false
namespace ABCFlow
open Set Filter Fin.NatCast
open scoped Topology

noncomputable def certifiedLegData : SectionLegData :=
  sectionLegDataOfWindows legWindows legWindows_coveringBounds

noncomputable def certifiedReturnSystem : ReturnHorseshoe := certifiedLegData.horseshoe

noncomputable def certifiedFlowTube : Set Torus := certifiedReturnSystem.flowTube

theorem certifiedFlowTube_compact : IsCompact certifiedFlowTube :=
  certifiedReturnSystem.flowTube_compact

theorem certifiedFlowTube_image_eq (t : ℝ) :
    torusFlow t '' certifiedFlowTube = certifiedFlowTube :=
  certifiedReturnSystem.flowTube_image_eq t

theorem entropy_gt_01313142 :
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) < flowEntropy :=
  certifiedReturnSystem.entropy_gt_sharper_block certifiedLegData.horseshoe_time_upper

theorem entropy_ge_perron_rate :
    ((Real.log EntropyConstants.root / EntropyConstants.meanTime : ℝ) : EReal) ≤
      flowEntropy :=
  certifiedReturnSystem.entropy_ge_parry_expression certifiedLegData.horseshoe_time_upper

/-- The sharper rate holds on a specific compact fully invariant set, with
standard topological entropy of the restricted time-one map. -/
theorem certifiedFlowTube_entropy_gt :
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) <
      Dynamics.coverEntropy
        ((certifiedReturnSystem.flowTube_mapsTo 1).restrict
          (torusFlow 1) certifiedFlowTube certifiedFlowTube) univ := by
  let W := FixedWeightWords.family 1600000000 300000000
  have hW : 0 < W.card := by
    rw [FixedWeightWords.family_card]
    exact Nat.choose_pos (by norm_num)
  have hc : ∀ a ∈ W, ReturnHorseshoe.wordCost SectionLegData.roofUpper a ≤
      (58799697325 : ℝ) := by
    intro a ha
    rw [FixedWeightWords.family_cost SectionLegData.roofUpper ha]
    simpa [SectionLegData.roofUpper] using SharpBlockEntropy.block_cost_le
  have hr : (1313142 : ℝ) / 100000000 * 58799697325 < Real.log (W.card : ℝ) := by
    rw [FixedWeightWords.family_card]
    exact SharpBlockEntropy.log_card_lower
  exact certifiedReturnSystem.entropy_gt_restrict_of_block certifiedFlowTube
    certifiedReturnSystem.subset_flowTube (certifiedReturnSystem.flowTube_mapsTo 1)
    SectionLegData.roofUpper certifiedLegData.horseshoe_time_upper W hW (by norm_num) hc hr

/-- Every nonempty closed word is a torus-periodic physical streamline with
its loop-count displacement, real-time drift, and no nonzero cover period. -/
theorem exists_certified_periodic_drift {n : ℕ} [NeZero n]
    (w : Fin n → Fin 9) (hw : ClosedLegWord w) :
    ∃ (x : Space) (T : ℝ),
      project x ∈ (Geometry.rectangles (Geometry.source (w 0))).carrier ∧
      0 < T ∧
      (∑ i ∈ Finset.range n, Geometry.lowerTime (w (i : Fin n))) ≤ T ∧
      T ≤ (∑ i ∈ Finset.range n, Geometry.upperTime (w (i : Fin n))) ∧
      torusFlow T (project x) = project x ∧
      coverFlow T x = x + deck (fun i =>
        (ClosedWordDeck.count w 0 : ℤ) * Geometry.loopA i +
        (ClosedWordDeck.count w 1 : ℤ) * Geometry.loopB i) ∧
      (∀ U : ℝ, U ≠ 0 → coverFlow U x ≠ x) ∧
      (∀ i : Fin 3, Tendsto (fun t : ℝ => (coverFlow t x i - x i) / t) atTop
        (𝓝 (deck (fun j => (ClosedWordDeck.count w 0 : ℤ) * Geometry.loopA j +
          (ClosedWordDeck.count w 1 : ℤ) * Geometry.loopB j) i / T))) := by
  obtain ⟨x, T, hx, hT, hlo, hhi, hclose, htorus, _⟩ :=
    exists_certified_torus_closing_lift w hw
  have hsum : (∑ i ∈ Finset.range n, Geometry.deckOffset (w (i : Fin n))) =
      fun i => (ClosedWordDeck.count w 0 : ℤ) * Geometry.loopA i +
        (ClosedWordDeck.count w 1 : ℤ) * Geometry.loopB i := by
    rw [← Fin.sum_univ_eq_sum_range]
    simpa using ClosedWordDeck.sum_offsets w hw
  rw [hsum] at hclose
  have hk := Geometry.rotation_ne_zero (ClosedWordDeck.counts_nonempty w hw)
  exact ⟨x, T, hx, hT, hlo, hhi, htorus, hclose,
    fun U hU => CoverDrift.no_cover_period (ne_of_gt hT) hclose hk hU,
    fun i => CoverDrift.average_velocity (ne_of_gt hT) hclose i⟩

end ABCFlow
