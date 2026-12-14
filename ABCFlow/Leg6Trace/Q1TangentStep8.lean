/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState9
import ABCFlow.Leg6Data.Q1TangentState8
import ABCFlow.Leg6Trace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-14628746419863 : ℚ) / 1152921504606846976, (-220763147943 : ℚ) / 18014398509481984⟩, ⟨(-1411260486013 : ℚ) / 144115188075855872, (-5075429035003 : ℚ) / 576460752303423488⟩, ⟨(1466286080357 : ℚ) / 1152921504606846976, (377966866409 : ℚ) / 288230376151711744⟩], ![⟨(-9138197742063 : ℚ) / 288230376151711744, (-3674266987481 : ℚ) / 144115188075855872⟩, ⟨(122683540722953 : ℚ) / 1152921504606846976, (130105960029433 : ℚ) / 1152921504606846976⟩, ⟨(28388518261611 : ℚ) / 288230376151711744, (16466563392143 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg6Trace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
