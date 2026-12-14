/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock17_19Numeric
import ABCFlow.KAMCoreIIJetBlock14_16Actual
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetBlock17_19

def trace : List (FramedSourceJetStep 2) := [KAMCoreIIJetStep17.certificate, KAMCoreIIJetStep18.certificate, KAMCoreIIJetStep19.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state17 KAMCoreIIJetStep16.output trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStep17.context_accepted, KAMCoreIIJetStep17.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep18.context_accepted, KAMCoreIIJetStep18.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep19.context_accepted, KAMCoreIIJetStep19.certificate_valid, True.intro⟩

theorem finish_state : FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state17 trace =
    KAMCoreIIC0.Family.state20 := rfl
theorem finish_boxes : FramedSourceJetTrace.finishBoxes KAMCoreIIJetStep16.output trace =
    KAMCoreIIJetStep19.output := rfl
theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = ((3/16) : ℚ) := by
  change ((0 : ℚ) + (1/16) + (1/16) + (1/16)) = (3/16)
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state20.MemAt ξ (coverFlow (5/4) y) ∧
      KAMCoreIIJetStep19.output.Mem KAMCoreIIC0.Family.state20.remainderFrame
        (SourceJet3.actual (5/4) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetBlock14_16.actual_point_and_jets_mem hy
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state17
    KAMCoreIIJetStep16.output trace trace_accepted (ξ := ξ) (17/16)
    y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  rw [finish_state, finish_boxes, elapsed_exact] at h
  have ht : (((3/16) : ℚ) : ℝ) + (17/16) = (5/4) := by norm_num
  simpa only [ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state20.MemAt v (coverFlow (5/4) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStep19.output.Mem KAMCoreIIC0.Family.state20.remainderFrame
        (SourceJet3.actual (5/4) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetBlock17_19
