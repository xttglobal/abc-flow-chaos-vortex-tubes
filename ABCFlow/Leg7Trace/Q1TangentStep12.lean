/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState13
import ABCFlow.Leg7Data.Q1TangentState12
import ABCFlow.Leg7Trace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(587679615535 : ℚ) / 1152921504606846976, (398166582131 : ℚ) / 576460752303423488⟩, ⟨(-556527552015 : ℚ) / 576460752303423488, (-7394790735 : ℚ) / 9007199254740992⟩, ⟨(1458401702083 : ℚ) / 1152921504606846976, (382468803787 : ℚ) / 288230376151711744⟩], ![⟨(-3264393455351 : ℚ) / 18014398509481984, (-184133649416377 : ℚ) / 1152921504606846976⟩, ⟨(-80960800737209 : ℚ) / 288230376151711744, (-147690155191909 : ℚ) / 576460752303423488⟩, ⟨(-297679317710475 : ℚ) / 1152921504606846976, (-134442810735565 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg7Trace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
