/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock8_10Numeric
import ABCFlow.KAMCoreIIJetBlockFiveSevenActual
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetBlock8_10

def trace : List (FramedSourceJetStep 2) := [KAMCoreIIJetStep8.certificate, KAMCoreIIJetStep9.certificate, KAMCoreIIJetStep10.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state8 KAMCoreIIJetStepSeven.output trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStep8.context_accepted, KAMCoreIIJetStep8.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep9.context_accepted, KAMCoreIIJetStep9.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep10.context_accepted, KAMCoreIIJetStep10.certificate_valid, True.intro⟩

theorem finish_state : FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state8 trace =
    KAMCoreIIC0.Family.state11 := rfl
theorem finish_boxes : FramedSourceJetTrace.finishBoxes KAMCoreIIJetStepSeven.output trace =
    KAMCoreIIJetStep10.output := rfl
theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = ((3/16) : ℚ) := by
  change ((0 : ℚ) + (1/16) + (1/16) + (1/16)) = (3/16)
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state11.MemAt ξ (coverFlow (11/16) y) ∧
      KAMCoreIIJetStep10.output.Mem KAMCoreIIC0.Family.state11.remainderFrame
        (SourceJet3.actual (11/16) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetBlockFiveSeven.actual_point_and_jets_mem hy
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state8
    KAMCoreIIJetStepSeven.output trace trace_accepted (ξ := ξ) (1/2)
    y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  rw [finish_state, finish_boxes, elapsed_exact] at h
  have ht : (((3/16) : ℚ) : ℝ) + (1/2) = (11/16) := by norm_num
  simpa only [ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state11.MemAt v (coverFlow (11/16) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStep10.output.Mem KAMCoreIIC0.Family.state11.remainderFrame
        (SourceJet3.actual (11/16) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetBlock8_10
