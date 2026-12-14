/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState54
import ABCFlow.Leg6Data.Q1TangentState53
import ABCFlow.Leg6Trace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(-9471292142239 : ℚ) / 576460752303423488, (-6627363137387 : ℚ) / 576460752303423488⟩, ⟨(-24101339800005 : ℚ) / 576460752303423488, (-10616750076599 : ℚ) / 288230376151711744⟩, ⟨(2116921203561 : ℚ) / 72057594037927936, (38742038608927 : ℚ) / 1152921504606846976⟩], ![⟨(-73255669245697 : ℚ) / 1152921504606846976, (-19109393778905 : ℚ) / 1152921504606846976⟩, ⟨(-396718988369917 : ℚ) / 1152921504606846976, (-162579412158861 : ℚ) / 576460752303423488⟩, ⟨(134896200526417 : ℚ) / 288230376151711744, (571106551706639 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg6Trace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
