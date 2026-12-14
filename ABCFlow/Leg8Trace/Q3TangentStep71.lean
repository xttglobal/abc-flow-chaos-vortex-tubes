/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState72
import ABCFlow.Leg8Data.Q3TangentState71
import ABCFlow.Leg8Trace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(151915883154893 : ℚ) / 576460752303423488, (87276006406833 : ℚ) / 288230376151711744⟩, ⟨(-341481441224075 : ℚ) / 1152921504606846976, (-74820467640645 : ℚ) / 288230376151711744⟩, ⟨(61863980289527 : ℚ) / 1152921504606846976, (59182617810255 : ℚ) / 576460752303423488⟩], ![⟨(337858176971849 : ℚ) / 288230376151711744, (1609960213671089 : ℚ) / 1152921504606846976⟩, ⟨(-1874901171618491 : ℚ) / 1152921504606846976, (-1614929112082489 : ℚ) / 1152921504606846976⟩, ⟨(184306693411931 : ℚ) / 288230376151711744, (31746714014739 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg8Trace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
