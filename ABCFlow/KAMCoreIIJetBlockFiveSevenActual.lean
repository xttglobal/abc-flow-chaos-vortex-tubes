/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlockFiveSevenNumeric
import ABCFlow.KAMCoreIIJetStepFourActual
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetBlockFiveSeven

def trace : List (FramedSourceJetStep 2) :=
  [KAMCoreIIJetStepFive.certificate, KAMCoreIIJetStepSix.certificate,
   KAMCoreIIJetStepSeven.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state5 KAMCoreIIJetStepFour.output trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStepFive.context_accepted,
    KAMCoreIIJetStepFive.certificate_valid,
    rfl, rfl, KAMCoreIIJetStepSix.context_accepted,
    KAMCoreIIJetStepSix.certificate_valid,
    rfl, rfl, KAMCoreIIJetStepSeven.context_accepted,
    KAMCoreIIJetStepSeven.certificate_valid, True.intro⟩

theorem finish_state : FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state5 trace =
    KAMCoreIIC0.Family.state8 := rfl
theorem finish_boxes : FramedSourceJetTrace.finishBoxes KAMCoreIIJetStepFour.output trace =
    KAMCoreIIJetStepSeven.output := rfl
theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = (3/16 : ℚ) := by
  change (0 + (1 : ℚ)/16 + 1/16 + 1/16) = 3/16
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state8.MemAt ξ (coverFlow (1/2) y) ∧
      KAMCoreIIJetStepSeven.output.Mem KAMCoreIIC0.Family.state8.remainderFrame
        (SourceJet3.actual (1/2) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetStepFour.actual_point_and_jets_mem hy
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state5
    KAMCoreIIJetStepFour.output trace trace_accepted (ξ := ξ) (5/16)
    y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  rw [finish_state, finish_boxes, elapsed_exact] at h
  have ht : ((3/16 : ℚ) : ℝ) + 5/16 = 1/2 := by norm_num
  simpa only [ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state8.MemAt v (coverFlow (1/2) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStepSeven.output.Mem KAMCoreIIC0.Family.state8.remainderFrame
        (SourceJet3.actual (1/2) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetBlockFiveSeven
