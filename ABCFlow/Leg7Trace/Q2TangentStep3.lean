/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState4
import ABCFlow.Leg7Data.Q2TangentState3
import ABCFlow.Leg7Trace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-778524496309 : ℚ) / 1152921504606846976, (-181092460955 : ℚ) / 288230376151711744⟩, ⟨(-2070443735017 : ℚ) / 1152921504606846976, (-997904365013 : ℚ) / 576460752303423488⟩, ⟨(657452687075 : ℚ) / 1152921504606846976, (870392326353 : ℚ) / 1152921504606846976⟩], ![⟨(-375392123672675 : ℚ) / 1152921504606846976, (-92756778031721 : ℚ) / 288230376151711744⟩, ⟨(-3256503275043 : ℚ) / 576460752303423488, (654187216359 : ℚ) / 18014398509481984⟩, ⟨(-3790283881593 : ℚ) / 72057594037927936, (-21673235444517 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg7Trace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
