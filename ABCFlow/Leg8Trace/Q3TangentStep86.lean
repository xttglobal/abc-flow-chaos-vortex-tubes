/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState87
import ABCFlow.Leg8Data.Q3TangentState86
import ABCFlow.Leg8Trace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(15381920060189 : ℚ) / 576460752303423488, (54943336466945 : ℚ) / 1152921504606846976⟩, ⟨(-517689665122553 : ℚ) / 1152921504606846976, (-454423332559225 : ℚ) / 1152921504606846976⟩, ⟨(-8955928346777 : ℚ) / 18014398509481984, (-255136645781839 : ℚ) / 576460752303423488⟩], ![⟨(12592442793927 : ℚ) / 576460752303423488, (54416580663991 : ℚ) / 576460752303423488⟩, ⟨(-1849280389645493 : ℚ) / 1152921504606846976, (-1634843037576317 : ℚ) / 1152921504606846976⟩, ⟨(-1803682018250251 : ℚ) / 1152921504606846976, (-1573220905132029 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg8Trace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
