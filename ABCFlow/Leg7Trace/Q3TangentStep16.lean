/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState17
import ABCFlow.Leg7Data.Q3TangentState16
import ABCFlow.Leg7Trace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(361048611743 : ℚ) / 288230376151711744, (1678703761215 : ℚ) / 1152921504606846976⟩, ⟨(-595671150753 : ℚ) / 1152921504606846976, (-61266114417 : ℚ) / 144115188075855872⟩, ⟨(931034300949 : ℚ) / 576460752303423488, (1008800882717 : ℚ) / 576460752303423488⟩], ![⟨(-127501010591003 : ℚ) / 1152921504606846976, (-109892750040737 : ℚ) / 1152921504606846976⟩, ⟨(-436680561776563 : ℚ) / 1152921504606846976, (-203885621683131 : ℚ) / 576460752303423488⟩, ⟨(-411194953262005 : ℚ) / 1152921504606846976, (-382637181017857 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg7Trace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
