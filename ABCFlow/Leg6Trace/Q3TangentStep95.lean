/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState96
import ABCFlow.Leg6Data.Q3TangentState95
import ABCFlow.Leg6Trace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-14501595910205 : ℚ) / 576460752303423488, (-12764438552275 : ℚ) / 576460752303423488⟩, ⟨(-55028325862335 : ℚ) / 1152921504606846976, (-26097865955461 : ℚ) / 576460752303423488⟩, ⟨(-5116598845507 : ℚ) / 72057594037927936, (-79668872379529 : ℚ) / 1152921504606846976⟩], ![⟨(9803357397523 : ℚ) / 144115188075855872, (11961728195525 : ℚ) / 144115188075855872⟩, ⟨(-1076330395286673 : ℚ) / 1152921504606846976, (-1065790994096493 : ℚ) / 1152921504606846976⟩, ⟨(-945218473531243 : ℚ) / 1152921504606846976, (-116550223357855 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg6Trace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
