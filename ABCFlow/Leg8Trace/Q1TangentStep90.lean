/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState91
import ABCFlow.Leg8Data.Q1TangentState90
import ABCFlow.Leg8Trace.Q1Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-11984231749861 : ℚ) / 144115188075855872, (-58751916165811 : ℚ) / 1152921504606846976⟩, ⟨(-860740255329649 : ℚ) / 1152921504606846976, (-760263179157725 : ℚ) / 1152921504606846976⟩, ⟨(-112660420819395 : ℚ) / 144115188075855872, (-402760274104997 : ℚ) / 576460752303423488⟩], ![⟨(-93777381272029 : ℚ) / 288230376151711744, (-129662478518837 : ℚ) / 576460752303423488⟩, ⟨(-1479407248714457 : ℚ) / 576460752303423488, (-1306018529510339 : ℚ) / 576460752303423488⟩, ⟨(-2912334023277057 : ℚ) / 1152921504606846976, (-2569950319102431 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg8Trace.Q1.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
