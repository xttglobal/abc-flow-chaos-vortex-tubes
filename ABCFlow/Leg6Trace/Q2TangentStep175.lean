/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState176
import ABCFlow.Leg6Data.Q2TangentState175
import ABCFlow.Leg6Trace.Q2Step175

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step175 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step175
  inputBox := box175
  outputBox := box176
  tubeBox := ![![⟨(-72742854821059 : ℚ) / 576460752303423488, (-57536307724899 : ℚ) / 576460752303423488⟩, ⟨(214586444027569 : ℚ) / 1152921504606846976, (17403433101005 : ℚ) / 72057594037927936⟩, ⟨(200228582734067 : ℚ) / 576460752303423488, (436973475151869 : ℚ) / 1152921504606846976⟩], ![⟨(245800308669551 : ℚ) / 576460752303423488, (587980745889897 : ℚ) / 1152921504606846976⟩, ⟨(-354612944940027 : ℚ) / 576460752303423488, (-253005161392737 : ℚ) / 576460752303423488⟩, ⟨(-1117926410993461 : ℚ) / 1152921504606846976, (-1015724157168063 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step175_accepted : step175.check = true := by
  apply step175.check_of_parts ABCFlow.Leg6Trace.Q2.step175_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
