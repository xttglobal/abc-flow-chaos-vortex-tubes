/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState15
import ABCFlow.Leg8Data.Q1TangentState14
import ABCFlow.Leg8Trace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(1066792861503 : ℚ) / 1152921504606846976, (323545874211 : ℚ) / 288230376151711744⟩, ⟨(-829037375567 : ℚ) / 1152921504606846976, (-169899913359 : ℚ) / 288230376151711744⟩, ⟨(1732973864399 : ℚ) / 1152921504606846976, (115857092641 : ℚ) / 72057594037927936⟩], ![⟨(-165893961307691 : ℚ) / 1152921504606846976, (-144299792078705 : ℚ) / 1152921504606846976⟩, ⟨(-377689911153447 : ℚ) / 1152921504606846976, (-175468232866583 : ℚ) / 576460752303423488⟩, ⟨(-86128198173421 : ℚ) / 288230376151711744, (-316560341825229 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg8Trace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
