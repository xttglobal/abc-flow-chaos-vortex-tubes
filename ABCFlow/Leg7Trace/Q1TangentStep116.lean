/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState117
import ABCFlow.Leg7Data.Q1TangentState116
import ABCFlow.Leg7Trace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(111481891061169 : ℚ) / 1152921504606846976, (136525556952755 : ℚ) / 1152921504606846976⟩, ⟨(-151050445212425 : ℚ) / 1152921504606846976, (-3337100064471 : ℚ) / 36028797018963968⟩, ⟨(-158623011317283 : ℚ) / 576460752303423488, (-2365637351987 : ℚ) / 9007199254740992⟩], ![⟨(131117193719707 : ℚ) / 288230376151711744, (632436915270147 : ℚ) / 1152921504606846976⟩, ⟨(-247252165342129 : ℚ) / 576460752303423488, (-307578605364021 : ℚ) / 1152921504606846976⟩, ⟨(-1189316092074319 : ℚ) / 1152921504606846976, (-1142162226227071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg7Trace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
