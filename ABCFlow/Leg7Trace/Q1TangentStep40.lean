/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState41
import ABCFlow.Leg7Data.Q1TangentState40
import ABCFlow.Leg7Trace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(9108524905653 : ℚ) / 288230376151711744, (42410214455053 : ℚ) / 1152921504606846976⟩, ⟨(-12057331972159 : ℚ) / 576460752303423488, (-4978073410461 : ℚ) / 288230376151711744⟩, ⟨(24754530724075 : ℚ) / 1152921504606846976, (14372131618665 : ℚ) / 576460752303423488⟩], ![⟨(166551815915291 : ℚ) / 1152921504606846976, (198929743897291 : ℚ) / 1152921504606846976⟩, ⟨(-888227167413539 : ℚ) / 1152921504606846976, (-882821770548221 : ℚ) / 1152921504606846976⟩, ⟨(-634594083141351 : ℚ) / 1152921504606846976, (-37005200533229 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg7Trace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
