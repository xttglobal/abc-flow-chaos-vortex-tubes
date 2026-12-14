/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState34
import ABCFlow.Leg6Data.Q0TangentState33
import ABCFlow.Leg6Trace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11012427252637 : ℚ) / 1152921504606846976, (13165415686157 : ℚ) / 1152921504606846976⟩, ⟨(-39666850443123 : ℚ) / 1152921504606846976, (-37538069357873 : ℚ) / 1152921504606846976⟩, ⟨(-7592752446039 : ℚ) / 576460752303423488, (-3119993476621 : ℚ) / 288230376151711744⟩], ![⟨(-40021147040973 : ℚ) / 288230376151711744, (-109561603916921 : ℚ) / 1152921504606846976⟩, ⟨(463182976271561 : ℚ) / 576460752303423488, (15906540080373 : ℚ) / 18014398509481984⟩, ⟨(584821159002729 : ℚ) / 576460752303423488, (1252243557784769 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg6Trace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
