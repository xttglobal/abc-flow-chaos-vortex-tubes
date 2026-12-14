/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock14_16Numeric
import ABCFlow.KAMCoreIIJetBlock11_13Actual
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetBlock14_16

def trace : List (FramedSourceJetStep 2) := [KAMCoreIIJetStep14.certificate, KAMCoreIIJetStep15.certificate, KAMCoreIIJetStep16.certificate]

theorem trace_accepted : FramedSourceJetTrace.Accepted
    KAMCoreIIC0.Family.state14 KAMCoreIIJetStep13.output trace := by
  exact ⟨rfl, rfl, KAMCoreIIJetStep14.context_accepted, KAMCoreIIJetStep14.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep15.context_accepted, KAMCoreIIJetStep15.certificate_valid,
    rfl, rfl, KAMCoreIIJetStep16.context_accepted, KAMCoreIIJetStep16.certificate_valid, True.intro⟩

theorem finish_state : FramedSourceJetTrace.finishState KAMCoreIIC0.Family.state14 trace =
    KAMCoreIIC0.Family.state17 := rfl
theorem finish_boxes : FramedSourceJetTrace.finishBoxes KAMCoreIIJetStep13.output trace =
    KAMCoreIIJetStep16.output := rfl
theorem elapsed_exact : FramedSourceJetTrace.elapsed trace = ((3/16) : ℚ) := by
  change ((0 : ℚ) + (1/16) + (1/16) + (1/16)) = (3/16)
  norm_num

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state17.MemAt ξ (coverFlow (17/16) y) ∧
      KAMCoreIIJetStep16.output.Mem KAMCoreIIC0.Family.state17.remainderFrame
        (SourceJet3.actual (17/16) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetBlock11_13.actual_point_and_jets_mem hy
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state14
    KAMCoreIIJetStep13.output trace trace_accepted (ξ := ξ) (7/8)
    y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  rw [finish_state, finish_boxes, elapsed_exact] at h
  have ht : (((3/16) : ℚ) : ℝ) + (7/8) = (17/16) := by norm_num
  simpa only [ht] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state17.MemAt v (coverFlow (17/16) (KAM.coreIIStart v)) ∧
      KAMCoreIIJetStep16.output.Mem KAMCoreIIC0.Family.state17.remainderFrame
        (SourceJet3.actual (17/16) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetBlock14_16
