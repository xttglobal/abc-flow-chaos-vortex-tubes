/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState76
import ABCFlow.N0ReturnData.Q1TangentState75
import ABCFlow.N0ReturnTrace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(186634230657689 : ℚ) / 1152921504606846976, (208520697028083 : ℚ) / 1152921504606846976⟩, ⟨(-112220973549987 : ℚ) / 576460752303423488, (-105182996974941 : ℚ) / 576460752303423488⟩, ⟨(-100887829028813 : ℚ) / 1152921504606846976, (-63358024174139 : ℚ) / 1152921504606846976⟩], ![⟨(376071540727059 : ℚ) / 576460752303423488, (886550860261999 : ℚ) / 1152921504606846976⟩, ⟨(-595166401892125 : ℚ) / 576460752303423488, (-1074740465225991 : ℚ) / 1152921504606846976⟩, ⟨(-11179509444885 : ℚ) / 288230376151711744, (135964956639797 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.N0ReturnTrace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
