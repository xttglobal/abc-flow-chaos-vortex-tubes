/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState9
import ABCFlow.Leg8Data.Q1TangentState8
import ABCFlow.Leg8Trace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-26745039099 : ℚ) / 144115188075855872, (-14493098797 : ℚ) / 1152921504606846976⟩, ⟨(-1836733502089 : ℚ) / 1152921504606846976, (-833239830395 : ℚ) / 576460752303423488⟩, ⟨(1342594723711 : ℚ) / 1152921504606846976, (704331129465 : ℚ) / 576460752303423488⟩], ![⟨(-1215397125217 : ℚ) / 4503599627370496, (-286007701894033 : ℚ) / 1152921504606846976⟩, ⟨(-211589154647831 : ℚ) / 1152921504606846976, (-43713191148451 : ℚ) / 288230376151711744⟩, ⟨(-43772205376407 : ℚ) / 288230376151711744, (-73446086300293 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg8Trace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
