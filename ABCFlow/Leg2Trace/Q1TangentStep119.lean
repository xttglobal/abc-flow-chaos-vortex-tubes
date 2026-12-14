/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState120
import ABCFlow.Leg2Data.Q1TangentState119
import ABCFlow.Leg2Trace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(179420566154159 : ℚ) / 1152921504606846976, (106805382234407 : ℚ) / 576460752303423488⟩, ⟨(18391031512097 : ℚ) / 1152921504606846976, (3876337501553 : ℚ) / 72057594037927936⟩, ⟨(-153786000896545 : ℚ) / 576460752303423488, (-280707590414079 : ℚ) / 1152921504606846976⟩], ![⟨(106710177568041 : ℚ) / 144115188075855872, (1021710232376359 : ℚ) / 1152921504606846976⟩, ⟨(198260430789797 : ℚ) / 1152921504606846976, (405011275680439 : ℚ) / 1152921504606846976⟩, ⟨(-1384007587942457 : ℚ) / 1152921504606846976, (-307165667353315 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg2Trace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
