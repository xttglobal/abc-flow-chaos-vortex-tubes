/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState13
import ABCFlow.Leg7Data.Q2TangentState12
import ABCFlow.Leg7Trace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(587652255695 : ℚ) / 1152921504606846976, (398143523365 : ℚ) / 576460752303423488⟩, ⟨(-278290215773 : ℚ) / 288230376151711744, (-946658853205 : ℚ) / 1152921504606846976⟩, ⟨(1458217922297 : ℚ) / 1152921504606846976, (764833500859 : ℚ) / 576460752303423488⟩], ![⟨(-104448374354441 : ℚ) / 576460752303423488, (-46027075140963 : ℚ) / 288230376151711744⟩, ⟨(-323850083786303 : ℚ) / 1152921504606846976, (-295382551466001 : ℚ) / 1152921504606846976⟩, ⟨(-148865866881471 : ℚ) / 576460752303423488, (-134468437835229 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg7Trace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
