/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState11
import ABCFlow.Leg7Data.Q1TangentState10
import ABCFlow.Leg7Trace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(173816009517 : ℚ) / 1152921504606846976, (190474017575 : ℚ) / 576460752303423488⟩, ⟨(-1443544508865 : ℚ) / 1152921504606846976, (-317479766931 : ℚ) / 288230376151711744⟩, ⟨(169859289707 : ℚ) / 144115188075855872, (1403461569195 : ℚ) / 1152921504606846976⟩], ![⟨(-258442019559407 : ℚ) / 1152921504606846976, (-232449698544225 : ℚ) / 1152921504606846976⟩, ⟨(-33511318755971 : ℚ) / 144115188075855872, (-59189593076869 : ℚ) / 288230376151711744⟩, ⟨(-15023836089359 : ℚ) / 72057594037927936, (-13209626350421 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg7Trace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
