/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState28
import ABCFlow.Leg2Data.Q1TangentState27
import ABCFlow.Leg2Trace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5624088525219 : ℚ) / 1152921504606846976, (6408763160221 : ℚ) / 1152921504606846976⟩, ⟨(-1492672942109 : ℚ) / 1152921504606846976, (-576228954531 : ℚ) / 576460752303423488⟩, ⟨(4882401930785 : ℚ) / 1152921504606846976, (5410988285607 : ℚ) / 1152921504606846976⟩], ![⟨(-11653507518647 : ℚ) / 1152921504606846976, (-3764384156701 : ℚ) / 1152921504606846976⟩, ⟨(-178268101807177 : ℚ) / 288230376151711744, (-43159259543925 : ℚ) / 72057594037927936⟩, ⟨(-660052618548363 : ℚ) / 1152921504606846976, (-320514300355453 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg2Trace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
