/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState5
import ABCFlow.Leg2Data.Q1TangentState4
import ABCFlow.Leg2Trace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-645759870481 : ℚ) / 1152921504606846976, (-143000021537 : ℚ) / 288230376151711744⟩, ⟨(-943690463081 : ℚ) / 576460752303423488, (-1853201774813 : ℚ) / 1152921504606846976⟩, ⟨(193962176763 : ℚ) / 288230376151711744, (474649370807 : ℚ) / 576460752303423488⟩], ![⟨(-373604588106325 : ℚ) / 1152921504606846976, (-364991231655183 : ℚ) / 1152921504606846976⟩, ⟨(-57430557766403 : ℚ) / 1152921504606846976, (-4594585540735 : ℚ) / 576460752303423488⟩, ⟨(-1154539382671 : ℚ) / 18014398509481984, (-55148338934115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg2Trace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
