/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock11_13Numeric
import ABCFlow.KAMCoreIIJetBlock8_10Actual
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetBlock11_13

def trace : List (FramedSourceJetStep 2) := [KAMCoreIIJetStep11.certificate, KAMCoreIIJetStep12.certificate, KAMCoreIIJetStep13.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state11 KAMCoreIIJetStep10.output trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStep11.context_accepted, KAMCoreIIJetStep11.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep12.context_accepted, KAMCoreIIJetStep12.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep13.context_accepted, KAMCoreIIJetStep13.certificate_valid, True.intro⟩

theorem finish_state : FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state11 trace =
    KAMCoreIIC0.Family.state14 := rfl
theorem finish_boxes : FramedSourceJetTrace.finishBoxes KAMCoreIIJetStep10.output trace =
    KAMCoreIIJetStep13.output := rfl
theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = ((3/16) : ℚ) := by
  change ((0 : ℚ) + (1/16) + (1/16) + (1/16)) = (3/16)
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state14.MemAt ξ (coverFlow (7/8) y) ∧
      KAMCoreIIJetStep13.output.Mem KAMCoreIIC0.Family.state14.remainderFrame
        (SourceJet3.actual (7/8) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetBlock8_10.actual_point_and_jets_mem hy
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state11
    KAMCoreIIJetStep10.output trace trace_accepted (ξ := ξ) (11/16)
    y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  rw [finish_state, finish_boxes, elapsed_exact] at h
  have ht : (((3/16) : ℚ) : ℝ) + (11/16) = (7/8) := by norm_num
  simpa only [ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state14.MemAt v (coverFlow (7/8) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStep13.output.Mem KAMCoreIIC0.Family.state14.remainderFrame
        (SourceJet3.actual (7/8) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetBlock11_13
