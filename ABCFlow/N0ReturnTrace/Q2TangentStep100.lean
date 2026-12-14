/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState101
import ABCFlow.N0ReturnData.Q2TangentState100
import ABCFlow.N0ReturnTrace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-226922154117965 : ℚ) / 1152921504606846976, (-201694425326459 : ℚ) / 1152921504606846976⟩, ⟨(-532009432690891 : ℚ) / 576460752303423488, (-483742808274561 : ℚ) / 576460752303423488⟩, ⟨(-17645865751217 : ℚ) / 18014398509481984, (-1034302452444495 : ℚ) / 1152921504606846976⟩], ![⟨(-732357581252117 : ℚ) / 1152921504606846976, (-626185435001893 : ℚ) / 1152921504606846976⟩, ⟨(-481641286584167 : ℚ) / 144115188075855872, (-3487341366200121 : ℚ) / 1152921504606846976⟩, ⟨(-1985871756190065 : ℚ) / 576460752303423488, (-28249300665391 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.N0ReturnTrace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
