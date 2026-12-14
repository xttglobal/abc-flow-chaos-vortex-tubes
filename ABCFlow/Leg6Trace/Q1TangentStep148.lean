/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState149
import ABCFlow.Leg6Data.Q1TangentState148
import ABCFlow.Leg6Trace.Q1Step148

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step148 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step148
  inputBox := box148
  outputBox := box149
  tubeBox := ![![⟨(-37100301690915 : ℚ) / 1152921504606846976, (3284471300753 : ℚ) / 576460752303423488⟩, ⟨(410907779078707 : ℚ) / 576460752303423488, (943044741918837 : ℚ) / 1152921504606846976⟩, ⟨(57199758472807 : ℚ) / 72057594037927936, (515928241470751 : ℚ) / 576460752303423488⟩], ![⟨(-184548572257721 : ℚ) / 1152921504606846976, (-19948964096551 : ℚ) / 288230376151711744⟩, ⟨(-2483545674670833 : ℚ) / 1152921504606846976, (-2160877697235437 : ℚ) / 1152921504606846976⟩, ⟨(-576019018009501 : ℚ) / 288230376151711744, (-492534907200951 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step148_accepted : step148.check = true := by
  apply step148.check_of_parts ABCFlow.Leg6Trace.Q1.step148_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
