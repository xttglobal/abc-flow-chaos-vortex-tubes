/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState55
import ABCFlow.Leg6Data.Q1TangentState54
import ABCFlow.Leg6Trace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(-25540918593465 : ℚ) / 1152921504606846976, (-9464661375061 : ℚ) / 576460752303423488⟩, ⟨(-54998511273327 : ℚ) / 1152921504606846976, (-12047913533237 : ℚ) / 288230376151711744⟩, ⟨(38728419844777 : ℚ) / 1152921504606846976, (44386063291813 : ℚ) / 1152921504606846976⟩], ![⟨(-33996435755721 : ℚ) / 288230376151711744, (-72589417681173 : ℚ) / 1152921504606846976⟩, ⟨(-476690163068397 : ℚ) / 1152921504606846976, (-396006955361613 : ℚ) / 1152921504606846976⟩, ⟨(2228814719521 : ℚ) / 4503599627370496, (610752314628997 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg6Trace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
