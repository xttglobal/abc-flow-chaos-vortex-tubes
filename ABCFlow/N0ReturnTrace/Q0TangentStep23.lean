/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState24
import ABCFlow.N0ReturnData.Q0TangentState23
import ABCFlow.N0ReturnTrace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1821829566539 : ℚ) / 576460752303423488, (516153764721 : ℚ) / 144115188075855872⟩, ⟨(-284153247245 : ℚ) / 576460752303423488, (-451643020689 : ℚ) / 1152921504606846976⟩, ⟨(1768359342821 : ℚ) / 576460752303423488, (487148913119 : ℚ) / 144115188075855872⟩], ![⟨(-43842889452885 : ℚ) / 1152921504606846976, (-17407390265191 : ℚ) / 576460752303423488⟩, ⟨(-621428026113133 : ℚ) / 1152921504606846976, (-594442242500927 : ℚ) / 1152921504606846976⟩, ⟨(-145296608479085 : ℚ) / 288230376151711744, (-555830052855923 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.N0ReturnTrace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
