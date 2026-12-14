/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetPrefixNumeric2
import ABCFlow.KAMCoreIIJetStepOne
import ABCFlow.KAMCoreIIJetInitial

/-! Actual four-step core-II flow jets at time 1/4.
The same source parameter and original ambient section directions are retained.
The cube indexes base points; it is not the differentiation coordinate system. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAMCoreIIJetPrefixActual4

def trace : List (FramedSourceJetStep 2) :=
  [KAMCoreIIJetStepZero.certificate, KAMCoreIIJetStepOne.certificate,
   KAMCoreIIJetStepTwo.certificate, KAMCoreIIJetStepThree.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state0 KAMCoreIIJetStepZero.input trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStepZero.context_accepted,
    KAMCoreIIJetStepZero.certificate_valid,
    rfl, rfl, KAMCoreIIJetStepOne.context_accepted,
    KAMCoreIIJetStepOne.certificate_valid,
    rfl, rfl, KAMCoreIIJetStepTwo.context_accepted,
    KAMCoreIIJetStepTwo.certificate_valid,
    rfl, rfl, KAMCoreIIJetStepThree.context_accepted,
    KAMCoreIIJetStepThree.certificate_valid, True.intro⟩

theorem finish_state :
    FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state0 trace =
      KAMCoreIIC0.Family.state4 := rfl

theorem finish_boxes :
    FramedSourceJetTrace.finishBoxes KAMCoreIIJetStepZero.input trace =
      KAMCoreIIJetStepThree.output := rfl

theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = (1/4 : ℚ) := by
  change (0 + (1 : ℚ)/16 + 1/16 + 1/16 + 1/16) = 1/4
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state4.MemAt ξ (coverFlow (1/4) y) ∧
      KAMCoreIIJetStepThree.output.Mem KAMCoreIIC0.Family.state4.remainderFrame
        (SourceJet3.actual (1/4) y ![1,-1,0] ![1,0,1]) := by
  have h := FramedSourceJetTrace.initial_sound
    KAMCoreIIC0.Family.state0 KAMCoreIIJetStepZero.input trace trace_accepted
    y (![1,-1,0]) (![1,0,1]) hy KAMCoreIIJetStepZero.initial_packet_mem
  have ht : ((1/4 : ℚ) : ℝ) = (1/4 : ℝ) := by norm_num
  simpa only [finish_state, finish_boxes, elapsed_exact, ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state4.MemAt v (coverFlow (1/4) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStepThree.output.Mem KAMCoreIIC0.Family.state4.remainderFrame
        (SourceJet3.actual (1/4) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetPrefixActual4

