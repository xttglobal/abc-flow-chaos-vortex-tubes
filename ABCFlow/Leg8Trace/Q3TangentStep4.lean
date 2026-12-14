/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState5
import ABCFlow.Leg8Data.Q3TangentState4
import ABCFlow.Leg8Trace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-739976463819 : ℚ) / 1152921504606846976, (-655520011317 : ℚ) / 1152921504606846976⟩, ⟨(-1078996246827 : ℚ) / 576460752303423488, (-2118691380963 : ℚ) / 1152921504606846976⟩, ⟨(885875004915 : ℚ) / 1152921504606846976, (1083890171767 : ℚ) / 1152921504606846976⟩], ![⟨(-373350228152365 : ℚ) / 1152921504606846976, (-364706311007405 : ℚ) / 1152921504606846976⟩, ⟨(-57035013773527 : ℚ) / 1152921504606846976, (-8824778854733 : ℚ) / 1152921504606846976⟩, ⟨(-74592141771131 : ℚ) / 1152921504606846976, (-27867038629929 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg8Trace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
