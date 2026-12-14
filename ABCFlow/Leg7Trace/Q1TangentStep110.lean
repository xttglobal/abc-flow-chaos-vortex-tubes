/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState111
import ABCFlow.Leg7Data.Q1TangentState110
import ABCFlow.Leg7Trace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-4175590940177 : ℚ) / 1152921504606846976, (20248764686005 : ℚ) / 1152921504606846976⟩, ⟨(-423493892640859 : ℚ) / 1152921504606846976, (-359248929128665 : ℚ) / 1152921504606846976⟩, ⟨(-244258820024179 : ℚ) / 576460752303423488, (-26692796128063 : ℚ) / 72057594037927936⟩], ![⟨(28111092861209 : ℚ) / 288230376151711744, (201226463367553 : ℚ) / 1152921504606846976⟩, ⟨(-379415901594215 : ℚ) / 288230376151711744, (-1273564001484005 : ℚ) / 1152921504606846976⟩, ⟨(-106599072938323 : ℚ) / 72057594037927936, (-371645463718699 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg7Trace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
