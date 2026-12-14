/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState102
import ABCFlow.Leg2Data.Q1TangentState101
import ABCFlow.Leg2Trace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-190045778335871 : ℚ) / 1152921504606846976, (-163133547405807 : ℚ) / 1152921504606846976⟩, ⟨(-454495093873419 : ℚ) / 576460752303423488, (-814264798710159 : ℚ) / 1152921504606846976⟩, ⟨(-971371602970959 : ℚ) / 1152921504606846976, (-437948097037467 : ℚ) / 576460752303423488⟩], ![⟨(-318334917681779 : ℚ) / 576460752303423488, (-520595295101027 : ℚ) / 1152921504606846976⟩, ⟨(-879744002413645 : ℚ) / 288230376151711744, (-784558556209595 : ℚ) / 288230376151711744⟩, ⟨(-3648251476538031 : ℚ) / 1152921504606846976, (-3269826458657905 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg2Trace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
