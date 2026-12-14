/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState14
import ABCFlow.Leg8Data.Q1TangentState13
import ABCFlow.Leg8Trace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(844797909403 : ℚ) / 1152921504606846976, (1066893703257 : ℚ) / 1152921504606846976⟩, ⟨(-976666202851 : ℚ) / 1152921504606846976, (-811466977701 : ℚ) / 1152921504606846976⟩, ⟨(408650983393 : ℚ) / 288230376151711744, (216663979861 : ℚ) / 144115188075855872⟩], ![⟨(-187414860548791 : ℚ) / 1152921504606846976, (-163951068981505 : ℚ) / 1152921504606846976⟩, ⟨(-2742928287667 : ℚ) / 9007199254740992, (-324127191804563 : ℚ) / 1152921504606846976⟩, ⟨(-9902876556815 : ℚ) / 36028797018963968, (-288640180185343 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg8Trace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
