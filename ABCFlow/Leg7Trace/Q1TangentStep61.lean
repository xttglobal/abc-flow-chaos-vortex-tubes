/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState62
import ABCFlow.Leg7Data.Q1TangentState61
import ABCFlow.Leg7Trace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(22828109031353 : ℚ) / 36028797018963968, (784353381727233 : ℚ) / 1152921504606846976⟩, ⟨(-359883894248361 : ℚ) / 576460752303423488, (-661519038912687 : ℚ) / 1152921504606846976⟩, ⟨(281395817269051 : ℚ) / 576460752303423488, (604791102652557 : ℚ) / 1152921504606846976⟩], ![⟨(976055210258825 : ℚ) / 288230376151711744, (4203544698827273 : ℚ) / 1152921504606846976⟩, ⟨(-4325518933114369 : ℚ) / 1152921504606846976, (-4006459718168399 : ℚ) / 1152921504606846976⟩, ⟨(3121100218105643 : ℚ) / 1152921504606846976, (853125475714781 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg7Trace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
