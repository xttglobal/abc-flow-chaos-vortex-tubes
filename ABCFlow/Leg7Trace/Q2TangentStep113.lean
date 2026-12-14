/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState114
import ABCFlow.Leg7Data.Q2TangentState113
import ABCFlow.Leg7Trace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(55562988935439 : ℚ) / 1152921504606846976, (76282157532849 : ℚ) / 1152921504606846976⟩, ⟨(-274504236448251 : ℚ) / 1152921504606846976, (-225378163427483 : ℚ) / 1152921504606846976⟩, ⟨(-92300965906025 : ℚ) / 288230376151711744, (-333868082004829 : ℚ) / 1152921504606846976⟩], ![⟨(322807217044877 : ℚ) / 1152921504606846976, (402268126385951 : ℚ) / 1152921504606846976⟩, ⟨(-972474963928597 : ℚ) / 1152921504606846976, (-777363604132571 : ℚ) / 1152921504606846976⟩, ⟨(-663945945237901 : ℚ) / 576460752303423488, (-75234672979595 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg7Trace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
