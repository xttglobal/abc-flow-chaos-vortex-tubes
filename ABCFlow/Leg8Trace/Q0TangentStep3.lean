/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState4
import ABCFlow.Leg8Data.Q0TangentState3
import ABCFlow.Leg8Trace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-49730306605 : ℚ) / 72057594037927936, (-369805702545 : ℚ) / 576460752303423488⟩, ⟨(-1081019149063 : ℚ) / 576460752303423488, (-521580924369 : ℚ) / 288230376151711744⟩, ⟨(346812980657 : ℚ) / 576460752303423488, (459130133987 : ℚ) / 576460752303423488⟩], ![⟨(-377460735339525 : ℚ) / 1152921504606846976, (-186664531846643 : ℚ) / 576460752303423488⟩, ⟨(-2561554799609 : ℚ) / 288230376151711744, (9595877376711 : ℚ) / 288230376151711744⟩, ⟨(-55705207090305 : ℚ) / 1152921504606846976, (-39533453337147 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg8Trace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
