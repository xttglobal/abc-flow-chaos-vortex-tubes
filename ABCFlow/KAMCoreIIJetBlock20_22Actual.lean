/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock20_22Numeric
import ABCFlow.KAMCoreIIJetBlock17_19Actual
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetBlock20_22

def trace : List (FramedSourceJetStep 2) := [KAMCoreIIJetStep20.certificate, KAMCoreIIJetStep21.certificate, KAMCoreIIJetStep22.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state20 KAMCoreIIJetStep19.output trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStep20.context_accepted, KAMCoreIIJetStep20.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep21.context_accepted, KAMCoreIIJetStep21.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep22.context_accepted, KAMCoreIIJetStep22.certificate_valid, True.intro⟩

theorem finish_state : FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state20 trace =
    KAMCoreIIC0.Family.state23 := rfl
theorem finish_boxes : FramedSourceJetTrace.finishBoxes KAMCoreIIJetStep19.output trace =
    KAMCoreIIJetStep22.output := rfl
theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = ((3/16) : ℚ) := by
  change ((0 : ℚ) + (1/16) + (1/16) + (1/16)) = (3/16)
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state23.MemAt ξ (coverFlow (23/16) y) ∧
      KAMCoreIIJetStep22.output.Mem KAMCoreIIC0.Family.state23.remainderFrame
        (SourceJet3.actual (23/16) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetBlock17_19.actual_point_and_jets_mem hy
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state20
    KAMCoreIIJetStep19.output trace trace_accepted (ξ := ξ) (5/4)
    y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  rw [finish_state, finish_boxes, elapsed_exact] at h
  have ht : (((3/16) : ℚ) : ℝ) + (5/4) = (23/16) := by norm_num
  simpa only [ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state23.MemAt v (coverFlow (23/16) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStep22.output.Mem KAMCoreIIC0.Family.state23.remainderFrame
        (SourceJet3.actual (23/16) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetBlock20_22
