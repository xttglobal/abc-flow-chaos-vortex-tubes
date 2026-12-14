/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState116
import ABCFlow.Leg6Data.Q1TangentState115
import ABCFlow.Leg6Trace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(-143389085716975 : ℚ) / 288230376151711744, (-495472123916813 : ℚ) / 1152921504606846976⟩, ⟨(23013218730507 : ℚ) / 72057594037927936, (441897935324443 : ℚ) / 1152921504606846976⟩, ⟨(-111303347936963 : ℚ) / 288230376151711744, (-387001920557311 : ℚ) / 1152921504606846976⟩], ![⟨(2156342734793339 : ℚ) / 1152921504606846976, (157298735557633 : ℚ) / 72057594037927936⟩, ⟨(-2721971528620061 : ℚ) / 1152921504606846976, (-2396224037579105 : ℚ) / 1152921504606846976⟩, ⟨(672707879539955 : ℚ) / 576460752303423488, (1692520957132193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg6Trace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
