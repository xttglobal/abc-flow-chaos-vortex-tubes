/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState60
import ABCFlow.Leg8Data.Q2TangentState59
import ABCFlow.Leg8Trace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(646174989971103 : ℚ) / 1152921504606846976, (353298553896761 : ℚ) / 576460752303423488⟩, ⟨(-319507797654303 : ℚ) / 576460752303423488, (-288292719989567 : ℚ) / 576460752303423488⟩, ⟨(498222823455419 : ℚ) / 1152921504606846976, (546166858518517 : ℚ) / 1152921504606846976⟩], ![⟨(1669359153263109 : ℚ) / 576460752303423488, (3662336761426469 : ℚ) / 1152921504606846976⟩, ⟨(-3746363352430683 : ℚ) / 1152921504606846976, (-3416046036914685 : ℚ) / 1152921504606846976⟩, ⟨(2626438727581833 : ℚ) / 1152921504606846976, (2935333827939797 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg8Trace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
