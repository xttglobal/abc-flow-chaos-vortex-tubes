/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepZero
import ABCFlow.KAMCoreIIC0.Family.Source

/-! Concrete actual first-step higher derivatives for every original core-ii
source parameter. The initial packet premise is discharged explicitly. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIJetStepZero
open KAMCoreIIPrecise

theorem initial_frame (v : Space) :
    affineCombination KAMCoreIIC0.Family.state0.remainderFrame v = v := by
  ext i
  fin_cases i <;> simp [affineCombination,KAMCoreIIC0.Family.state0,rationalVector,
    Fin.sum_univ_three]

theorem initial_packet_mem : input.Mem KAMCoreIIC0.Family.state0.remainderFrame
    (SourceJet3.initial ![1,-1,0] ![1,0,1]) := by
  have hu : FrameMem KAMCoreIIC0.Family.state0.remainderFrame tangent0_0.inputBox ![1,-1,0] := by
    refine ⟨![1,-1,0],?_,(initial_frame _).symm⟩
    intro i
    change RationalInterval.Mem _ _
    fin_cases i <;> norm_num [tangent0_0,RationalInterval.Mem]
  have hv : FrameMem KAMCoreIIC0.Family.state0.remainderFrame tangent0_1.inputBox ![1,0,1] := by
    refine ⟨![1,0,1],?_,(initial_frame _).symm⟩
    intro i
    change RationalInterval.Mem _ _
    fin_cases i <;> norm_num [tangent0_1,RationalInterval.Mem]
  have hz : FrameMem KAMCoreIIC0.Family.state0.remainderFrame zeroBox 0 := by
    refine ⟨0,?_,(initial_frame _).symm⟩
    intro i; simpa [zeroBox] using RationalInterval.mem_point 0
  exact ⟨hu,hv,hz,hz,hz,hz,hz,hz,hz⟩

theorem actual_jets_mem {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    output.Mem KAMCoreIIC0.Family.state1.remainderFrame
      (SourceJet3.actual (1/16) y ![1,-1,0] ![1,0,1]) := by
  have h := jets_mem_of_valid certificate_valid hy initial_packet_mem
  have he : SourceJet3.advance (1/16) y (SourceJet3.initial ![1,-1,0] ![1,0,1]) =
      SourceJet3.actual (1/16) y ![1,-1,0] ![1,0,1] := by
    simpa using SourceJet3.advance_actual (1/16) 0 y (![1,-1,0]) (![1,0,1])
  exact he ▸ h

theorem core_source_jets_mem (v : Fin 2 → ℝ) (hv : v ∈ PlanarLoop.cube (Fin 2)) :
    output.Mem KAMCoreIIC0.Family.state1.remainderFrame
      (SourceJet3.actual (1/16) (KAM.coreIIStart v) ![1,-1,0] ![1,0,1]) :=
  actual_jets_mem (KAMCoreIIC0.Family.initial_mem v hv)

end ABCFlow.KAMCoreIIJetStepZero

