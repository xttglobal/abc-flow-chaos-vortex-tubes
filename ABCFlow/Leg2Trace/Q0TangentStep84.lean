/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState85
import ABCFlow.Leg2Data.Q0TangentState84
import ABCFlow.Leg2Trace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(31263776299139 : ℚ) / 576460752303423488, (39343157998959 : ℚ) / 576460752303423488⟩, ⟨(-176237459131281 : ℚ) / 576460752303423488, (-156167459923061 : ℚ) / 576460752303423488⟩, ⟨(-399386517998553 : ℚ) / 1152921504606846976, (-355371985883439 : ℚ) / 1152921504606846976⟩], ![⟨(81323391272077 : ℚ) / 576460752303423488, (231366774469119 : ℚ) / 1152921504606846976⟩, ⟨(-1456192789087883 : ℚ) / 1152921504606846976, (-1307692314039921 : ℚ) / 1152921504606846976⟩, ⟨(-686318265536033 : ℚ) / 576460752303423488, (-594024441627889 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg2Trace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
