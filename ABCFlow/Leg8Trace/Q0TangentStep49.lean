/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState50
import ABCFlow.Leg8Data.Q0TangentState49
import ABCFlow.Leg8Trace.Q0Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(82078630729379 : ℚ) / 576460752303423488, (96207008801683 : ℚ) / 576460752303423488⟩, ⟨(-36174641645643 : ℚ) / 288230376151711744, (-60335528026231 : ℚ) / 576460752303423488⟩, ⟨(230474883817 : ℚ) / 2251799813685248, (69846288086781 : ℚ) / 576460752303423488⟩], ![⟨(815697197198637 : ℚ) / 1152921504606846976, (240973397480181 : ℚ) / 288230376151711744⟩, ⟨(-618957200932463 : ℚ) / 576460752303423488, (-282439339495581 : ℚ) / 288230376151711744⟩, ⟨(191293280773429 : ℚ) / 1152921504606846976, (170837819245515 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg8Trace.Q0.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
