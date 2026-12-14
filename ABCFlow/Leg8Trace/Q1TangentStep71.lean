/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState72
import ABCFlow.Leg8Data.Q1TangentState71
import ABCFlow.Leg8Trace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(302652572592783 : ℚ) / 1152921504606846976, (347720291735901 : ℚ) / 1152921504606846976⟩, ⟨(-340160805217321 : ℚ) / 1152921504606846976, (-298170858944755 : ℚ) / 1152921504606846976⟩, ⟨(15217071267019 : ℚ) / 288230376151711744, (29293663701235 : ℚ) / 288230376151711744⟩], ![⟨(668685874611997 : ℚ) / 576460752303423488, (796782540622685 : ℚ) / 576460752303423488⟩, ⟨(-464569419421407 : ℚ) / 288230376151711744, (-800297435484171 : ℚ) / 576460752303423488⟩, ⟨(365114984163921 : ℚ) / 576460752303423488, (503188307872967 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg8Trace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
