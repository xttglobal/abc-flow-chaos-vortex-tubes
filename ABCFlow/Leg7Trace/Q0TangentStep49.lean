/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState50
import ABCFlow.Leg7Data.Q0TangentState49
import ABCFlow.Leg7Trace.Q0Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(147870894573639 : ℚ) / 1152921504606846976, (86699511592109 : ℚ) / 576460752303423488⟩, ⟨(-63835619173233 : ℚ) / 576460752303423488, (-106363647461255 : ℚ) / 1152921504606846976⟩, ⟨(104989145772851 : ℚ) / 1152921504606846976, (31093432364731 : ℚ) / 288230376151711744⟩], ![⟨(757988571296539 : ℚ) / 1152921504606846976, (896728942620507 : ℚ) / 1152921504606846976⟩, ⟨(-618335097550917 : ℚ) / 576460752303423488, (-570832260660429 : ℚ) / 576460752303423488⟩, ⟨(2088324593631 : ℚ) / 36028797018963968, (210639273501445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg7Trace.Q0.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
