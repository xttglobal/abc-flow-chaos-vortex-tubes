/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState29
import ABCFlow.Leg2Data.Q1TangentState28
import ABCFlow.Leg2Trace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(6406835497071 : ℚ) / 1152921504606846976, (3657087506525 : ℚ) / 576460752303423488⟩, ⟨(-1917761934105 : ℚ) / 1152921504606846976, (-372863480627 : ℚ) / 288230376151711744⟩, ⟨(5409615449529 : ℚ) / 1152921504606846976, (6008599187193 : ℚ) / 1152921504606846976⟩], ![⟨(-1934615469151 : ℚ) / 576460752303423488, (134035298855 : ℚ) / 36028797018963968⟩, ⟨(-731499187207637 : ℚ) / 1152921504606846976, (-177684153678399 : ℚ) / 288230376151711744⟩, ⟨(-673443133674481 : ℚ) / 1152921504606846976, (-328459896156919 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg2Trace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
