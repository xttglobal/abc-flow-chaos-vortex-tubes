/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState109
import ABCFlow.N0ReturnData.Q2TangentState108
import ABCFlow.N0ReturnTrace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-22094968021683 : ℚ) / 1152921504606846976, (248434720393 : ℚ) / 288230376151711744⟩, ⟨(-820405467351 : ℚ) / 2251799813685248, (-89504411925995 : ℚ) / 288230376151711744⟩, ⟨(-476159765708341 : ℚ) / 1152921504606846976, (-414629032635041 : ℚ) / 1152921504606846976⟩], ![⟨(16812099068279 : ℚ) / 576460752303423488, (118731431934891 : ℚ) / 1152921504606846976⟩, ⟨(-766077581984955 : ℚ) / 576460752303423488, (-1295491653080317 : ℚ) / 1152921504606846976⟩, ⟨(-211271698972131 : ℚ) / 144115188075855872, (-1468085663039377 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.N0ReturnTrace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
