/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState102
import ABCFlow.Leg6Data.Q3TangentState101
import ABCFlow.Leg6Trace.Q3Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-33634430880379 : ℚ) / 576460752303423488, (-57812779372323 : ℚ) / 1152921504606846976⟩, ⟨(-13412803110557 : ℚ) / 576460752303423488, (-18251234849451 : ℚ) / 1152921504606846976⟩, ⟨(-99885308639803 : ℚ) / 1152921504606846976, (-95427778005887 : ℚ) / 1152921504606846976⟩], ![⟨(111361072480521 : ℚ) / 576460752303423488, (132401290098937 : ℚ) / 576460752303423488⟩, ⟨(-272958873811795 : ℚ) / 288230376151711744, (-270966021809043 : ℚ) / 288230376151711744⟩, ⟨(-770757387772043 : ℚ) / 1152921504606846976, (-355827790467329 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg6Trace.Q3.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
