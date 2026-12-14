/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState6
import ABCFlow.N0ReturnData.Q3TangentState5
import ABCFlow.N0ReturnTrace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-615303691605 : ℚ) / 1152921504606846976, (-505053488895 : ℚ) / 1152921504606846976⟩, ⟨(-1003365742365 : ℚ) / 576460752303423488, (-244074505025 : ℚ) / 144115188075855872⟩, ⟨(493054277083 : ℚ) / 576460752303423488, (569936932677 : ℚ) / 576460752303423488⟩], ![⟨(-365029119870399 : ℚ) / 1152921504606846976, (-175716028209859 : ℚ) / 576460752303423488⟩, ⟨(-6342186601801 : ℚ) / 72057594037927936, (-428938078691 : ℚ) / 9007199254740992⟩, ⟨(-47799984117857 : ℚ) / 576460752303423488, (-18477546362407 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.N0ReturnTrace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
