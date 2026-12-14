/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FixedWeightWords
import ABCFlow.BlockEntropyConstants
import ABCFlow.EventCellData

/-!
The original physical entropy threshold follows from the actual return
horseshoe with the declared two roof bounds. Consequently the nine complete
fixed-time leg certificate families imply both original target statements.
No such numerical family is instantiated in this module.
-/

set_option autoImplicit false

namespace ABCFlow

theorem ReturnHorseshoe.entropyClaim (S : ReturnHorseshoe)
    (hupper : ∀ x, S.returnTime x ≤ SectionLegData.roofUpper (S.code x 0)) : EntropyClaim := by
  let W := FixedWeightWords.family 100000 20000
  have hW : 0 < W.card := by
    rw [FixedWeightWords.family_card]
    exact Nat.choose_pos (by norm_num)
  have hc : ∀ a ∈ W, ReturnHorseshoe.wordCost SectionLegData.roofUpper a ≤ (3814436 : ℝ) := by
    intro a ha
    rw [FixedWeightWords.family_cost SectionLegData.roofUpper ha]
    simpa [SectionLegData.roofUpper] using BlockEntropyConstants.block_cost_le
  have hr : (131 : ℝ) / 10000 * 3814436 < Real.log (W.card : ℝ) := by
    rw [FixedWeightWords.family_card]
    exact BlockEntropyConstants.log_card_lower
  simpa only [EntropyClaim, EReal.coe_div, EReal.coe_natCast] using!
    S.entropy_gt_of_block SectionLegData.roofUpper hupper W hW (by norm_num) hc hr

theorem SectionLegData.entropyClaim (L : SectionLegData) : EntropyClaim :=
  L.horseshoe.entropyClaim L.horseshoe_time_upper

theorem SectionLegData.fullGoal (L : SectionLegData) : FullGoal :=
  ⟨L.fullShiftClaim, L.entropyClaim⟩

theorem fullGoal_of_event_windows (B : ∀ e, SectionLegWindow e)
    (h : ∀ e, (B e).CoveringBounds) : FullGoal :=
  (sectionLegDataOfWindows B h).fullGoal

theorem fullGoal_of_fixed_time_cell_certificates (B : ∀ e, SectionLegWindow e)
    (n : Fin 9 → Fin 2 → ℕ) (hn : ∀ e j, 0 < n e j)
    (c : ∀ e, SourceGrid.Index (n e) → EventCellData.Certificate)
    (hcheck : ∀ e k, (c e k).check (n e) = true)
    (hE : ∀ e k, (c e k).Encloses (B e) (n e) k)
    (hcover : ∀ e, EventImage.coveringCheck e (n e) (fun k => (c e k).result) = true) :
    FullGoal := by
  apply fullGoal_of_event_windows B
  intro e
  exact EventImage.coveringBounds (B e) (hn e) (fun k => (c e k).result)
    (fun k => (c e k).result_check (hcheck e k))
    (fun k => (c e k).result_encloses (hn e) (hcheck e k) (B e) k (hE e k)) (hcover e)

end ABCFlow
