/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState15
import ABCFlow.Leg7Data.Q1TangentState14
import ABCFlow.Leg7Trace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(125854312279 : ℚ) / 144115188075855872, (1221922484763 : ℚ) / 1152921504606846976⟩, ⟨(-411095008471 : ℚ) / 576460752303423488, (-42631017347 : ℚ) / 72057594037927936⟩, ⟨(809748414319 : ℚ) / 576460752303423488, (432620284781 : ℚ) / 288230376151711744⟩], ![⟨(-164627999351081 : ℚ) / 1152921504606846976, (-71630825089213 : ℚ) / 576460752303423488⟩, ⟨(-94845572505719 : ℚ) / 288230376151711744, (-175677974891653 : ℚ) / 576460752303423488⟩, ⟨(-354269887504543 : ℚ) / 1152921504606846976, (-40730337653783 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg7Trace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
