/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState76
import ABCFlow.Leg7Data.Q1TangentState75
import ABCFlow.Leg7Trace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(234449925691983 : ℚ) / 1152921504606846976, (264640387273447 : ℚ) / 1152921504606846976⟩, ⟨(-273754649518579 : ℚ) / 1152921504606846976, (-250328732248257 : ℚ) / 1152921504606846976⟩, ⟨(-35317438177481 : ℚ) / 576460752303423488, (-24139589815857 : ℚ) / 1152921504606846976⟩], ![⟨(966561751862437 : ℚ) / 1152921504606846976, (35851640040321 : ℚ) / 36028797018963968⟩, ⟨(-1464586500302551 : ℚ) / 1152921504606846976, (-1296941786409479 : ℚ) / 1152921504606846976⟩, ⟨(72962618889875 : ℚ) / 576460752303423488, (370873377976685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg7Trace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
