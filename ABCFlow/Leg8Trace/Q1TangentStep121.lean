/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState122
import ABCFlow.Leg8Data.Q1TangentState121
import ABCFlow.Leg8Trace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(276809237392567 : ℚ) / 1152921504606846976, (165056603763249 : ℚ) / 576460752303423488⟩, ⟨(55830451423305 : ℚ) / 576460752303423488, (43225080376627 : ℚ) / 288230376151711744⟩, ⟨(-426336506477117 : ℚ) / 1152921504606846976, (-376729880219305 : ℚ) / 1152921504606846976⟩], ![⟨(571312950109555 : ℚ) / 576460752303423488, (1375619097593915 : ℚ) / 1152921504606846976⟩, ⟨(563467516068359 : ℚ) / 1152921504606846976, (411565696482827 : ℚ) / 576460752303423488⟩, ⟨(-862489910986077 : ℚ) / 576460752303423488, (-46458712241365 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg8Trace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
