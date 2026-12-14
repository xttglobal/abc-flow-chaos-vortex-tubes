/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState71
import ABCFlow.Leg8Data.Q0TangentState70
import ABCFlow.Leg8Trace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(339509684305997 : ℚ) / 1152921504606846976, (390644112327367 : ℚ) / 1152921504606846976⟩, ⟨(-379853287880137 : ℚ) / 1152921504606846976, (-331405060186751 : ℚ) / 1152921504606846976⟩, ⟨(110806448507033 : ℚ) / 1152921504606846976, (85782161629045 : ℚ) / 576460752303423488⟩], ![⟨(385034734147189 : ℚ) / 288230376151711744, (914667060260603 : ℚ) / 576460752303423488⟩, ⟨(-1047265778565941 : ℚ) / 576460752303423488, (-1802401004978561 : ℚ) / 1152921504606846976⟩, ⟨(484342214479957 : ℚ) / 576460752303423488, (317226344472083 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg8Trace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
