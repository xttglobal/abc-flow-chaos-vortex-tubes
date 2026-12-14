/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState55
import ABCFlow.Leg8Data.Q0TangentState54
import ABCFlow.Leg8Trace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(355603644145201 : ℚ) / 1152921504606846976, (410954921068781 : ℚ) / 1152921504606846976⟩, ⟨(-171047938744549 : ℚ) / 576460752303423488, (-145243622001823 : ℚ) / 576460752303423488⟩, ⟨(267652879340463 : ℚ) / 1152921504606846976, (311697597231591 : ℚ) / 1152921504606846976⟩], ![⟨(904921264875937 : ℚ) / 576460752303423488, (2103015579093363 : ℚ) / 1152921504606846976⟩, ⟨(-2204365908889261 : ℚ) / 1152921504606846976, (-1939795760164277 : ℚ) / 1152921504606846976⟩, ⟨(1169255720829075 : ℚ) / 1152921504606846976, (1446560697706521 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg8Trace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
