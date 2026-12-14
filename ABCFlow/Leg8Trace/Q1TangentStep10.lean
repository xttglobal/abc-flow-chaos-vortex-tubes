/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState11
import ABCFlow.Leg8Data.Q1TangentState10
import ABCFlow.Leg8Trace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(192143969645 : ℚ) / 1152921504606846976, (408749899255 : ℚ) / 1152921504606846976⟩, ⟨(-745589981599 : ℚ) / 576460752303423488, (-1306311687521 : ℚ) / 1152921504606846976⟩, ⟨(180668463383 : ℚ) / 144115188075855872, (747634451839 : ℚ) / 576460752303423488⟩], ![⟨(-260664941699381 : ℚ) / 1152921504606846976, (-234449258260213 : ℚ) / 1152921504606846976⟩, ⟨(-270648405633073 : ℚ) / 1152921504606846976, (-59952426632045 : ℚ) / 288230376151711744⟩, ⟨(-232246686737199 : ℚ) / 1152921504606846976, (-50844854996775 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg8Trace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
