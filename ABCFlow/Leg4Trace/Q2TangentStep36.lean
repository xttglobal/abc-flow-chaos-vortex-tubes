/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState37
import ABCFlow.Leg4Data.Q2TangentState36
import ABCFlow.Leg4Trace.Q2Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(17043630013329 : ℚ) / 1152921504606846976, (19751651181369 : ℚ) / 1152921504606846976⟩, ⟨(-9732326325281 : ℚ) / 1152921504606846976, (-7954367379193 : ℚ) / 1152921504606846976⟩, ⟨(752906636277 : ℚ) / 72057594037927936, (13797810447225 : ℚ) / 1152921504606846976⟩], ![⟨(4107264895843 : ℚ) / 72057594037927936, (81315422660277 : ℚ) / 1152921504606846976⟩, ⟨(-393673465189249 : ℚ) / 576460752303423488, (-784971210284101 : ℚ) / 1152921504606846976⟩, ⟨(-668878825582345 : ℚ) / 1152921504606846976, (-324615378335747 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg4Trace.Q2.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
