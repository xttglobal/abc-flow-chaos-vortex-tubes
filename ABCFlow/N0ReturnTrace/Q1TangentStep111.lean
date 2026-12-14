/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState112
import ABCFlow.N0ReturnData.Q1TangentState111
import ABCFlow.N0ReturnTrace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(34449409446463 : ℚ) / 1152921504606846976, (52958295429009 : ℚ) / 1152921504606846976⟩, ⟨(-275251683696189 : ℚ) / 1152921504606846976, (-114826645215869 : ℚ) / 576460752303423488⟩, ⟨(-87407837284907 : ℚ) / 288230376151711744, (-313076423228275 : ℚ) / 1152921504606846976⟩], ![⟨(235369734787157 : ℚ) / 1152921504606846976, (152348459956111 : ℚ) / 576460752303423488⟩, ⟨(-494051330205645 : ℚ) / 576460752303423488, (-808768341742661 : ℚ) / 1152921504606846976⟩, ⟨(-1262527426917365 : ℚ) / 1152921504606846976, (-283514360174225 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.N0ReturnTrace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
