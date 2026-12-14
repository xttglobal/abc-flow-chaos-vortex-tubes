/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState10
import ABCFlow.Leg8Data.Q1TangentState9
import ABCFlow.Leg8Trace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-17090204795 : ℚ) / 1152921504606846976, (48543112113 : ℚ) / 288230376151711744⟩, ⟨(-417675912255 : ℚ) / 288230376151711744, (-1487476277893 : ℚ) / 1152921504606846976⟩, ⟨(1398013622407 : ℚ) / 1152921504606846976, (1448109307647 : ℚ) / 1152921504606846976⟩], ![⟨(-286491371953953 : ℚ) / 1152921504606846976, (-130106642302677 : ℚ) / 576460752303423488⟩, ⟨(-242112291093831 : ℚ) / 1152921504606846976, (-13038922004235 : ℚ) / 72057594037927936⟩, ⟨(-12725706038091 : ℚ) / 72057594037927936, (-87398995423717 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg8Trace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
