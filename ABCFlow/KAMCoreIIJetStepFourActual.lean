/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepFourNumeric
import ABCFlow.KAMCoreIIJetPrefixActual4
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetStepFour

theorem actual_point_and_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state5.MemAt ξ (coverFlow (5/16) y) ∧
      output.Mem KAMCoreIIC0.Family.state5.remainderFrame
        (SourceJet3.actual (5/16) y ![1,-1,0] ![1,0,1]) := by
  have hp := KAMCoreIIJetPrefixActual4.actual_point_and_jets_mem hy
  have ht : FramedSourceJetTrace.Accepted KAMCoreIIC0.Family.state4 input [certificate] :=
    ⟨rfl, rfl, context_accepted, certificate_valid, True.intro⟩
  have h := FramedSourceJetTrace.actual_sound KAMCoreIIC0.Family.state4 input
    [certificate] ht (ξ := ξ) (1/4) y (![1,-1,0]) (![1,0,1]) hp.1 hp.2
  have he : (FramedSourceJetTrace.elapsed [certificate] : ℝ) + 1/4 = 5/16 := by
    change ((0 + 1/16 : ℚ) : ℝ) + 1/4 = 5/16
    norm_num
  change KAMCoreIIC0.Family.state5.MemAt ξ
      (coverFlow ((FramedSourceJetTrace.elapsed [certificate] : ℝ) + 1/4) y) ∧
    output.Mem KAMCoreIIC0.Family.state5.remainderFrame
      (SourceJet3.actual ((FramedSourceJetTrace.elapsed [certificate] : ℝ) + 1/4)
        y ![1,-1,0] ![1,0,1]) at h
  simpa only [he] using h

theorem core_source_point_and_jets_mem (v : Fin 2 → ℝ)
    (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    KAMCoreIIC0.Family.state5.MemAt v (coverFlow (5/16) (KAM.coreIIStart v)) ∧
      output.Mem KAMCoreIIC0.Family.state5.remainderFrame
        (SourceJet3.actual (5/16) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_point_and_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetStepFour
