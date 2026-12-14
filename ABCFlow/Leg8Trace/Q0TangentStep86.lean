/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState87
import ABCFlow.Leg8Data.Q0TangentState86
import ABCFlow.Leg8Trace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(15009333489931 : ℚ) / 576460752303423488, (3388258933355 : ℚ) / 72057594037927936⟩, ⟨(-518035884132257 : ℚ) / 1152921504606846976, (-3552360664627 : ℚ) / 9007199254740992⟩, ⟨(-573357131094427 : ℚ) / 1152921504606846976, (-510442424543119 : ℚ) / 1152921504606846976⟩], ![⟨(10874481726023 : ℚ) / 576460752303423488, (26089033907761 : ℚ) / 288230376151711744⟩, ⟨(-914381405240211 : ℚ) / 576460752303423488, (-808337184064135 : ℚ) / 576460752303423488⟩, ⟨(-890666338953465 : ℚ) / 576460752303423488, (-388374685537003 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg8Trace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
