/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState187
import ABCFlow.Leg6Data.Q3TangentState186
import ABCFlow.Leg6Trace.Q3Step186

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step186 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step186
  inputBox := box186
  outputBox := box187
  tubeBox := ![![⟨(-391650444041123 : ℚ) / 576460752303423488, (-20021189511885 : ℚ) / 36028797018963968⟩, ⟨(-35984439683517 : ℚ) / 72057594037927936, (-437491837179439 : ℚ) / 1152921504606846976⟩, ⟨(740066348483295 : ℚ) / 1152921504606846976, (884302205875777 : ℚ) / 1152921504606846976⟩], ![⟨(2035107950749697 : ℚ) / 1152921504606846976, (1287844786412325 : ℚ) / 576460752303423488⟩, ⟨(1483466325318625 : ℚ) / 1152921504606846976, (2000340248823505 : ℚ) / 1152921504606846976⟩, ⟨(-2856873569825537 : ℚ) / 1152921504606846976, (-2278593577759425 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step186_accepted : step186.check = true := by
  apply step186.check_of_parts ABCFlow.Leg6Trace.Q3.step186_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
