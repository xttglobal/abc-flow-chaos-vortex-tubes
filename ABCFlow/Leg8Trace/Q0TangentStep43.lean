/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState44
import ABCFlow.Leg8Data.Q0TangentState43
import ABCFlow.Leg8Trace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(63734886188741 : ℚ) / 1152921504606846976, (74543097999247 : ℚ) / 1152921504606846976⟩, ⟨(-24063439950779 : ℚ) / 576460752303423488, (-39898211585527 : ℚ) / 1152921504606846976⟩, ⟨(21861726310151 : ℚ) / 576460752303423488, (25700467488073 : ℚ) / 576460752303423488⟩], ![⟨(18706128297135 : ℚ) / 72057594037927936, (177742443456969 : ℚ) / 576460752303423488⟩, ⟨(-863462862433879 : ℚ) / 1152921504606846976, (-421062223533459 : ℚ) / 576460752303423488⟩, ⟨(-193440129184259 : ℚ) / 576460752303423488, (-318567105762009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg8Trace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
