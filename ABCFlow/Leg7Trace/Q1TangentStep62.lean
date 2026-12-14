/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState63
import ABCFlow.Leg7Data.Q1TangentState62
import ABCFlow.Leg7Trace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(762520895139401 : ℚ) / 1152921504606846976, (399912353410611 : ℚ) / 576460752303423488⟩, ⟨(-185878564210869 : ℚ) / 288230376151711744, (-699697007072591 : ℚ) / 1152921504606846976⟩, ⟨(1143479478415 : ℚ) / 2251799813685248, (306502620631199 : ℚ) / 576460752303423488⟩], ![⟨(4070436741407513 : ℚ) / 1152921504606846976, (4276974482167829 : ℚ) / 1152921504606846976⟩, ⟨(-4438192318142789 : ℚ) / 1152921504606846976, (-4201129755470215 : ℚ) / 1152921504606846976⟩, ⟨(3296413277162985 : ℚ) / 1152921504606846976, (3507323508641423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg7Trace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
