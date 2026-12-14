/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState12
import ABCFlow.Leg7Data.Q1TangentState11
import ABCFlow.Leg7Trace.Q1Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(189896974297 : ℚ) / 576460752303423488, (147020481009 : ℚ) / 288230376151711744⟩, ⟨(-637787647725 : ℚ) / 576460752303423488, (-137824336621 : ℚ) / 144115188075855872⟩, ⟨(87693324023 : ℚ) / 72057594037927936, (1458765569781 : ℚ) / 1152921504606846976⟩], ![⟨(-233291445716539 : ℚ) / 1152921504606846976, (-207468183863231 : ℚ) / 1152921504606846976⟩, ⟨(-74051775722987 : ℚ) / 288230376151711744, (-266647770113555 : ℚ) / 1152921504606846976⟩, ⟨(-16821585569807 : ℚ) / 72057594037927936, (-120085096651543 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg7Trace.Q1.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
