/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState60
import ABCFlow.Leg6Data.Q1TangentState59
import ABCFlow.Leg6Trace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(-18772519738363 : ℚ) / 288230376151711744, (-62907071006445 : ℚ) / 1152921504606846976⟩, ⟨(-26693618312741 : ℚ) / 288230376151711744, (-23529740822865 : ℚ) / 288230376151711744⟩, ⟨(37796167891449 : ℚ) / 576460752303423488, (85376341441677 : ℚ) / 1152921504606846976⟩], ![⟨(-152701763754861 : ℚ) / 288230376151711744, (-492670484202391 : ℚ) / 1152921504606846976⟩, ⟨(-1036658748422517 : ℚ) / 1152921504606846976, (-451105415043649 : ℚ) / 576460752303423488⟩, ⟨(428223851606655 : ℚ) / 576460752303423488, (234589069096365 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg6Trace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
