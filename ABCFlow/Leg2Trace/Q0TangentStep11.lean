/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState12
import ABCFlow.Leg2Data.Q0TangentState11
import ABCFlow.Leg2Trace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(357444044049 : ℚ) / 1152921504606846976, (548573398025 : ℚ) / 1152921504606846976⟩, ⟨(-1145957785637 : ℚ) / 1152921504606846976, (-123061032373 : ℚ) / 144115188075855872⟩, ⟨(163810540843 : ℚ) / 144115188075855872, (682447398281 : ℚ) / 576460752303423488⟩], ![⟨(-235530268207929 : ℚ) / 1152921504606846976, (-209426632675613 : ℚ) / 1152921504606846976⟩, ⟨(-298105739788831 : ℚ) / 1152921504606846976, (-269276342452625 : ℚ) / 1152921504606846976⟩, ⟨(-259842308001877 : ℚ) / 1152921504606846976, (-115524272314973 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg2Trace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
