/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState72
import ABCFlow.Leg7Data.Q0TangentState71
import ABCFlow.Leg7Trace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(360098894173053 : ℚ) / 1152921504606846976, (414569651354373 : ℚ) / 1152921504606846976⟩, ⟨(-100933315598061 : ℚ) / 288230376151711744, (-44018806441243 : ℚ) / 144115188075855872⟩, ⟨(118516836033919 : ℚ) / 1152921504606846976, (183095376115781 : ℚ) / 1152921504606846976⟩], ![⟨(105998191666809 : ℚ) / 72057594037927936, (126002329908495 : ℚ) / 72057594037927936⟩, ⟨(-1154328313699029 : ℚ) / 576460752303423488, (-1985911470338187 : ℚ) / 1152921504606846976⟩, ⟨(1064965844901865 : ℚ) / 1152921504606846976, (349125919325809 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg7Trace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
