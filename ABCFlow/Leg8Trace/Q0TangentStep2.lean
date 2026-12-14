/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState3
import ABCFlow.Leg8Trace.Q0TangentStep1
import ABCFlow.Leg8Trace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-207953230061 : ℚ) / 288230376151711744, (-795551741481 : ℚ) / 1152921504606846976⟩, ⟨(-529930949069 : ℚ) / 288230376151711744, (-2020556666367 : ℚ) / 1152921504606846976⟩, ⟨(476509358859 : ℚ) / 1152921504606846976, (89767141347 : ℚ) / 144115188075855872⟩], ![⟨(-378768788110347 : ℚ) / 1152921504606846976, (-376756532243195 : ℚ) / 1152921504606846976⟩, ⟨(37812702296003 : ℚ) / 1152921504606846976, (86377719282117 : ℚ) / 1152921504606846976⟩, ⟨(-39571662694001 : ℚ) / 1152921504606846976, (-25437274054719 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg8Trace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
