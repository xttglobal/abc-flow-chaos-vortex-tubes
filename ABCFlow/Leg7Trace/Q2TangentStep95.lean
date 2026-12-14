/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState96
import ABCFlow.Leg7Data.Q2TangentState95
import ABCFlow.Leg7Trace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-250666457266359 : ℚ) / 1152921504606846976, (-53063449410049 : ℚ) / 288230376151711744⟩, ⟨(-1316616642954655 : ℚ) / 1152921504606846976, (-1211425216185407 : ℚ) / 1152921504606846976⟩, ⟨(-1356092171584605 : ℚ) / 1152921504606846976, (-1250308686208629 : ℚ) / 1152921504606846976⟩], ![⟨(-13799822001699 : ℚ) / 18014398509481984, (-94932655889585 : ℚ) / 144115188075855872⟩, ⟨(-2351786835862585 : ℚ) / 576460752303423488, (-1077144966929555 : ℚ) / 288230376151711744⟩, ⟨(-4677619836440917 : ℚ) / 1152921504606846976, (-4270760507081845 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg7Trace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
