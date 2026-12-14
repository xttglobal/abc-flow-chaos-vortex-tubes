/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterEnclosure
import ABCFlow.KAMCoreIQuarterArithmetic
import ABCFlow.KAMCoreIQuarterModel

/-! Actual original-section source jets from the complete quarter certificate.
The finite rounded context is bound to the same whole initial bracket and
signed quarter-hit window. No numerical twist assumption appears. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAM.CoreIQuarterActual
open Set ScaledFlowJointInterval CoreIQuarterArithmetic

theorem A_included (a i : Fin 3) : (CoreIQuarterEnclosure.A a i).Included (C.A a i) := by
  fin_cases a <;> fin_cases i <;> decide +kernel
theorem B_included (a i : Fin 3) : (CoreIQuarterEnclosure.B a i).Included (C.B a i) := by
  fin_cases a <;> fin_cases i <;> decide +kernel
theorem H_included (a b i : Fin 3) : (CoreIQuarterEnclosure.H a b i).Included (C.H a b i) := by
  fin_cases a <;> fin_cases b <;> fin_cases i <;> decide +kernel
theorem K_included (a b c i : Fin 3) : (CoreIQuarterEnclosure.K a b c i).Included (C.K a b c i) := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i <;> decide +kernel

theorem context_valid {b t : ℝ} (hit : CoreIQuarterModel.Hit b t) :
    C.Valid t (chart .i ![0,b]) := by
  have h := CoreIQuarterEnclosure.context_valid hit.1 hit.2.1
  exact ⟨fun a i => RationalInterval.mem_of_included (A_included a i) (h.forward a i),
    fun a i => RationalInterval.mem_of_included (B_included a i) (h.backward a i),
    fun a b i => RationalInterval.mem_of_included (H_included a b i) (h.hessian a b i),
    fun a b c i => RationalInterval.mem_of_included (K_included a b c i) (h.cubic a b c i)⟩

theorem u0_mem : Mem u0 (sectionLinear .i ![1,0]) := by
  intro i
  change RationalInterval.Mem (u0 i) (sectionLinear .i ![1,0] i)
  fin_cases i <;> norm_num [u0, sectionLinear, Foundations.Dynamics.chartLinear, e₁, e₂, RationalInterval.Mem]
theorem u1_mem : Mem u1 (sectionLinear .i ![0,1]) := by
  intro i
  change RationalInterval.Mem (u1 i) (sectionLinear .i ![0,1] i)
  fin_cases i <;> norm_num [u1, sectionLinear, Foundations.Dynamics.chartLinear, e₁, e₂, RationalInterval.Mem]

variable {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
include hit

theorem source1_0_mem : Mem (sourceA 0) (ReturnEventJet.source1 .i (4*t) ![0,b] ![1,0]) := by
  rw [CoreIQuarterHigher.source_first b t hit.2.2.1 hit.2.2.2]
  rw [show sourceA 0 = g7 from rfl, ← source1_0_eq]
  exact CoreIRoundedQuarter.fullA_mem (context_valid hit) u0_mem
theorem source1_1_mem : Mem (sourceA 1) (ReturnEventJet.source1 .i (4*t) ![0,b] ![0,1]) := by
  rw [CoreIQuarterHigher.source_first b t hit.2.2.1 hit.2.2.2]
  rw [show sourceA 1 = g15 from rfl, ← source1_1_eq]
  exact CoreIRoundedQuarter.fullA_mem (context_valid hit) u1_mem

theorem source2_0_mem : Mem (sourceH 0) (ReturnEventJet.source2 .i (4*t) ![0,b] ![1,0] ![1,0]) := by
  rw [CoreIQuarterHigher.source_second b t hit.2.2.1 hit.2.2.2]
  change Mem g36 _
  rw [← source2_0_eq]
  exact CoreIRoundedQuarter.fullH_mem (context_valid hit) u0_mem u0_mem
theorem source2_1_mem : Mem (sourceH 1) (ReturnEventJet.source2 .i (4*t) ![0,b] ![1,0] ![0,1]) := by
  rw [CoreIQuarterHigher.source_second b t hit.2.2.1 hit.2.2.2]
  change Mem g57 _
  rw [← source2_1_eq]
  exact CoreIRoundedQuarter.fullH_mem (context_valid hit) u0_mem u1_mem
theorem source2_2_mem : Mem (sourceH 2) (ReturnEventJet.source2 .i (4*t) ![0,b] ![0,1] ![0,1]) := by
  rw [CoreIQuarterHigher.source_second b t hit.2.2.1 hit.2.2.2]
  change Mem g78 _
  rw [← source2_2_eq]
  exact CoreIRoundedQuarter.fullH_mem (context_valid hit) u1_mem u1_mem

theorem source3_0_mem : Mem (sourceK 0) (ReturnEventJet.source3 .i (4*t) ![0,b] ![1,0] ![1,0] ![1,0]) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  change Mem g146 _
  rw [← source3_0_eq]
  exact CoreIRoundedQuarter.fullK_mem (context_valid hit) u0_mem u0_mem u0_mem
theorem source3_1_mem : Mem (sourceK 1) (ReturnEventJet.source3 .i (4*t) ![0,b] ![1,0] ![1,0] ![0,1]) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  change Mem g214 _
  rw [← source3_1_eq]
  exact CoreIRoundedQuarter.fullK_mem (context_valid hit) u0_mem u0_mem u1_mem
theorem source3_2_mem : Mem (sourceK 2) (ReturnEventJet.source3 .i (4*t) ![0,b] ![1,0] ![0,1] ![0,1]) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  change Mem g298 _
  rw [← source3_2_eq]
  exact CoreIRoundedQuarter.fullK_mem (context_valid hit) u0_mem u1_mem u1_mem
theorem source3_3_mem : Mem (sourceK 3) (ReturnEventJet.source3 .i (4*t) ![0,b] ![0,1] ![0,1] ![0,1]) := by
  rw [CoreIQuarterHigher.source_third b t hit.2.2.1 hit.2.2.2]
  change Mem g366 _
  rw [← source3_3_eq]
  exact CoreIRoundedQuarter.fullK_mem (context_valid hit) u1_mem u1_mem u1_mem

end ABCFlow.KAM.CoreIQuarterActual
