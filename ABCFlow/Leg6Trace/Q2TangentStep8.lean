/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState9
import ABCFlow.Leg6Data.Q2TangentState8
import ABCFlow.Leg6Trace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-7314178711227 : ℚ) / 576460752303423488, (-14128546404753 : ℚ) / 1152921504606846976⟩, ⟨(-11290042536435 : ℚ) / 1152921504606846976, (-10150823233647 : ℚ) / 1152921504606846976⟩, ⟨(366533740559 : ℚ) / 288230376151711744, (755834413967 : ℚ) / 576460752303423488⟩], ![⟨(-36557843402899 : ℚ) / 1152921504606846976, (-29398705777297 : ℚ) / 1152921504606846976⟩, ⟨(61341677147287 : ℚ) / 576460752303423488, (32526523613781 : ℚ) / 288230376151711744⟩, ⟨(113555885349157 : ℚ) / 1152921504606846976, (131734936772167 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg6Trace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
