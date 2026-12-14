/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState14
import ABCFlow.Leg8Data.Q2TangentState13
import ABCFlow.Leg8Trace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(844754776885 : ℚ) / 1152921504606846976, (66676661635 : ℚ) / 72057594037927936⟩, ⟨(-488396771963 : ℚ) / 576460752303423488, (-811613740369 : ℚ) / 1152921504606846976⟩, ⟨(817195624485 : ℚ) / 576460752303423488, (1733071520105 : ℚ) / 1152921504606846976⟩], ![⟨(-187389716263695 : ℚ) / 1152921504606846976, (-81962538185623 : ℚ) / 576460752303423488⟩, ⟨(-351110368665415 : ℚ) / 1152921504606846976, (-81034151698705 : ℚ) / 288230376151711744⟩, ⟨(-316948532388523 : ℚ) / 1152921504606846976, (-144347371948115 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg8Trace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
