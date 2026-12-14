/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState14
import ABCFlow.N0ReturnData.Q0TangentState13
import ABCFlow.N0ReturnTrace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(795561326197 : ℚ) / 1152921504606846976, (502305565665 : ℚ) / 576460752303423488⟩, ⟨(-457816784447 : ℚ) / 576460752303423488, (-759964619157 : ℚ) / 1152921504606846976⟩, ⟨(1540642545385 : ℚ) / 1152921504606846976, (1633894040465 : ℚ) / 1152921504606846976⟩], ![⟨(-23450710425717 : ℚ) / 144115188075855872, (-41029477609939 : ℚ) / 288230376151711744⟩, ⟨(-87755546582847 : ℚ) / 288230376151711744, (-162080106201297 : ℚ) / 576460752303423488⟩, ⟨(-315883673127127 : ℚ) / 1152921504606846976, (-287669183418627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.N0ReturnTrace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
