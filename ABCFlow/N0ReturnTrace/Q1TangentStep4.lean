/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState5
import ABCFlow.N0ReturnData.Q1TangentState4
import ABCFlow.N0ReturnTrace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-347074590371 : ℚ) / 576460752303423488, (-614862669551 : ℚ) / 1152921504606846976⟩, ⟨(-1014362491935 : ℚ) / 576460752303423488, (-1991982057593 : ℚ) / 1152921504606846976⟩, ⟨(208477863031 : ℚ) / 288230376151711744, (1020341600841 : ℚ) / 1152921504606846976⟩], ![⟨(-373597071236247 : ℚ) / 1152921504606846976, (-182490935471717 : ℚ) / 576460752303423488⟩, ⟨(-57424857805645 : ℚ) / 1152921504606846976, (-9184679106611 : ℚ) / 1152921504606846976⟩, ⟨(-18479001970755 : ℚ) / 288230376151711744, (-27584769966929 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.N0ReturnTrace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
