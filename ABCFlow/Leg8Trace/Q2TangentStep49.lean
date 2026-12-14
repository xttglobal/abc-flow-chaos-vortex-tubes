/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState50
import ABCFlow.Leg8Data.Q2TangentState49
import ABCFlow.Leg8Trace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(81996150832177 : ℚ) / 576460752303423488, (192223007265561 : ℚ) / 1152921504606846976⟩, ⟨(-144503017788109 : ℚ) / 1152921504606846976, (-120505277897533 : ℚ) / 1152921504606846976⟩, ⟨(117861057207799 : ℚ) / 1152921504606846976, (139526851388081 : ℚ) / 1152921504606846976⟩], ![⟨(819134932920203 : ℚ) / 1152921504606846976, (967927597384485 : ℚ) / 1152921504606846976⟩, ⟨(-620839519537863 : ℚ) / 576460752303423488, (-1133106103760679 : ℚ) / 1152921504606846976⟩, ⟨(96208453617947 : ℚ) / 576460752303423488, (85816467033455 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg8Trace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
