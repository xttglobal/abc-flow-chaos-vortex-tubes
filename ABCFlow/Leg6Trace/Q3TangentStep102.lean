/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState103
import ABCFlow.Leg6Data.Q3TangentState102
import ABCFlow.Leg6Trace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-19536964186903 : ℚ) / 288230376151711744, (-33511801166461 : ℚ) / 576460752303423488⟩, ⟨(-9261424927413 : ℚ) / 576460752303423488, (-8493170236241 : ℚ) / 1152921504606846976⟩, ⟨(-52609695155053 : ℚ) / 576460752303423488, (-99753224077447 : ℚ) / 1152921504606846976⟩], ![⟨(131279962115121 : ℚ) / 576460752303423488, (312040685143015 : ℚ) / 1152921504606846976⟩, ⟨(-1100437569497821 : ℚ) / 1152921504606846976, (-544297381010869 : ℚ) / 576460752303423488⟩, ⟨(-714527866254031 : ℚ) / 1152921504606846976, (-646210874249175 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg6Trace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
