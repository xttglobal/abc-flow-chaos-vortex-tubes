/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState82
import ABCFlow.Leg8Data.Q3TangentState81
import ABCFlow.Leg8Trace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(60827146824721 : ℚ) / 576460752303423488, (135378620747227 : ℚ) / 1152921504606846976⟩, ⟨(-289637601417423 : ℚ) / 1152921504606846976, (-132603595334033 : ℚ) / 576460752303423488⟩, ⟨(-319702143575311 : ℚ) / 1152921504606846976, (-70139895776763 : ℚ) / 288230376151711744⟩], ![⟨(357693617104711 : ℚ) / 1152921504606846976, (423608216672099 : ℚ) / 1152921504606846976⟩, ⟨(-569454371189611 : ℚ) / 576460752303423488, (-1069901733113383 : ℚ) / 1152921504606846976⟩, ⟨(-897038279180223 : ℚ) / 1152921504606846976, (-744472879308939 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg8Trace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
