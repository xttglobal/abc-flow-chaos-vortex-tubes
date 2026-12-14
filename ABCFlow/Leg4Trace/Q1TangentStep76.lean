/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState77
import ABCFlow.Leg4Data.Q1TangentState76
import ABCFlow.Leg4Trace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(183875810172131 : ℚ) / 1152921504606846976, (206239491593763 : ℚ) / 1152921504606846976⟩, ⟨(-6910043431657 : ℚ) / 36028797018963968, (-25674909304635 : ℚ) / 144115188075855872⟩, ⟨(-40705272701819 : ℚ) / 576460752303423488, (-22046446476529 : ℚ) / 576460752303423488⟩], ![⟨(372399924076219 : ℚ) / 576460752303423488, (881003224362431 : ℚ) / 1152921504606846976⟩, ⟨(-72156601733853 : ℚ) / 72057594037927936, (-1032047861728479 : ℚ) / 1152921504606846976⟩, ⟨(34339490091803 : ℚ) / 1152921504606846976, (212525352667477 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg4Trace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
