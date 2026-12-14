/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState79
import ABCFlow.N0ReturnData.Q0TangentState78
import ABCFlow.N0ReturnTrace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(36543100013683 : ℚ) / 288230376151711744, (160405325276443 : ℚ) / 1152921504606846976⟩, ⟨(-219763489766901 : ℚ) / 1152921504606846976, (-53032953662919 : ℚ) / 288230376151711744⟩, ⟨(-99186174512781 : ℚ) / 576460752303423488, (-82660540385319 : ℚ) / 576460752303423488⟩], ![⟨(514559024506459 : ℚ) / 1152921504606846976, (599447601471891 : ℚ) / 1152921504606846976⟩, ⟨(-510083225101213 : ℚ) / 576460752303423488, (-122992253942651 : ℚ) / 144115188075855872⟩, ⟨(-237119759830381 : ℚ) / 576460752303423488, (-163067389435643 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.N0ReturnTrace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
