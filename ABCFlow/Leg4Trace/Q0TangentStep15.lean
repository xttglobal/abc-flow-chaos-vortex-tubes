/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState16
import ABCFlow.Leg4Data.Q0TangentState15
import ABCFlow.Leg4Trace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(495797645585 : ℚ) / 576460752303423488, (586558382947 : ℚ) / 576460752303423488⟩, ⟨(-536714030151 : ℚ) / 1152921504606846976, (-218079254623 : ℚ) / 576460752303423488⟩, ⟨(709459389571 : ℚ) / 576460752303423488, (1529467112187 : ℚ) / 1152921504606846976⟩], ![⟨(-147317248383251 : ℚ) / 1152921504606846976, (-127796902062551 : ℚ) / 1152921504606846976⟩, ⟨(-403935405225915 : ℚ) / 1152921504606846976, (-188531858895897 : ℚ) / 576460752303423488⟩, ⟨(-46526259336731 : ℚ) / 144115188075855872, (-172231337747973 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg4Trace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
