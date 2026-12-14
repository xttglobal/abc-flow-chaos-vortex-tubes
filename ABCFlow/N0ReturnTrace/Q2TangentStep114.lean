/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState115
import ABCFlow.N0ReturnData.Q2TangentState114
import ABCFlow.N0ReturnTrace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(83785463739549 : ℚ) / 1152921504606846976, (51858244071615 : ℚ) / 576460752303423488⟩, ⟨(-81372761426415 : ℚ) / 576460752303423488, (-61942105936007 : ℚ) / 576460752303423488⟩, ⟨(-288385245962321 : ℚ) / 1152921504606846976, (-135656103361277 : ℚ) / 576460752303423488⟩], ![⟨(416659110309435 : ℚ) / 1152921504606846976, (125263230031443 : ℚ) / 288230376151711744⟩, ⟨(-555572720193417 : ℚ) / 1152921504606846976, (-394053476504321 : ℚ) / 1152921504606846976⟩, ⟨(-1089591899936241 : ℚ) / 1152921504606846976, (-516813323684855 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.N0ReturnTrace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
