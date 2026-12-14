/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState102
import ABCFlow.Leg6Data.Q1TangentState101
import ABCFlow.Leg6Trace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-2107036175431 : ℚ) / 36028797018963968, (-57945131604241 : ℚ) / 1152921504606846976⟩, ⟨(-26598507972523 : ℚ) / 1152921504606846976, (-18003197928255 : ℚ) / 1152921504606846976⟩, ⟨(-49932786915731 : ℚ) / 576460752303423488, (-95392307522551 : ℚ) / 1152921504606846976⟩], ![⟨(222448812008843 : ℚ) / 1152921504606846976, (264476536251739 : ℚ) / 1152921504606846976⟩, ⟨(-1089154340157791 : ℚ) / 1152921504606846976, (-1081219514424655 : ℚ) / 1152921504606846976⟩, ⟨(-24011072335711 : ℚ) / 36028797018963968, (-354628208160355 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg6Trace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
