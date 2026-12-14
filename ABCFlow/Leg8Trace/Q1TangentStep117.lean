/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState118
import ABCFlow.Leg8Data.Q1TangentState117
import ABCFlow.Leg8Trace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(37217383908721 : ℚ) / 288230376151711744, (178630819273937 : ℚ) / 1152921504606846976⟩, ⟨(-65407510587085 : ℚ) / 1152921504606846976, (-1329161074047 : ℚ) / 72057594037927936⟩, ⟨(-154595236779863 : ℚ) / 576460752303423488, (-294632739298343 : ℚ) / 1152921504606846976⟩], ![⟨(637399510878357 : ℚ) / 1152921504606846976, (763694008460973 : ℚ) / 1152921504606846976⟩, ⟨(-8958563091045 : ℚ) / 72057594037927936, (37960399317247 : ℚ) / 1152921504606846976⟩, ⟨(-588962176461069 : ℚ) / 576460752303423488, (-544853288161831 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg8Trace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
