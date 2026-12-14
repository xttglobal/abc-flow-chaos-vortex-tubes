/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState101
import ABCFlow.Leg3Data.Q2TangentState100
import ABCFlow.Leg3Trace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-50680990395047 : ℚ) / 288230376151711744, (-181408542364377 : ℚ) / 1152921504606846976⟩, ⟨(-953961079900931 : ℚ) / 1152921504606846976, (-435298239070567 : ℚ) / 576460752303423488⟩, ⟨(-505465846915035 : ℚ) / 576460752303423488, (-929296855230731 : ℚ) / 1152921504606846976⟩], ![⟨(-741677522516847 : ℚ) / 1152921504606846976, (-319768479818567 : ℚ) / 576460752303423488⟩, ⟨(-973850846680317 : ℚ) / 288230376151711744, (-1769077347902577 : ℚ) / 576460752303423488⟩, ⟨(-2005536453995693 : ℚ) / 576460752303423488, (-3665253801557835 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg3Trace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
