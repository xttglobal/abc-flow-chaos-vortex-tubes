/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState66
import ABCFlow.Leg7Data.Q1TangentState65
import ABCFlow.Leg7Trace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(699582337797689 : ℚ) / 1152921504606846976, (375398115230315 : ℚ) / 576460752303423488⟩, ⟨(-44483695643183 : ℚ) / 72057594037927936, (-333997186014115 : ℚ) / 576460752303423488⟩, ⟨(502704170581213 : ℚ) / 1152921504606846976, (556418725428293 : ℚ) / 1152921504606846976⟩], ![⟨(57279696652435 : ℚ) / 18014398509481984, (993931255450627 : ℚ) / 288230376151711744⟩, ⟨(-2105662036481307 : ℚ) / 576460752303423488, (-3929685492513769 : ℚ) / 1152921504606846976⟩, ⟨(3013437303379651 : ℚ) / 1152921504606846976, (3280034272319591 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg7Trace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
