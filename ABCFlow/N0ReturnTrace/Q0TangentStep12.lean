/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState13
import ABCFlow.N0ReturnData.Q0TangentState12
import ABCFlow.N0ReturnTrace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(294613543953 : ℚ) / 576460752303423488, (795633003135 : ℚ) / 1152921504606846976⟩, ⟨(-1068677220541 : ℚ) / 1152921504606846976, (-901449180195 : ℚ) / 1152921504606846976⟩, ⟨(1466620803719 : ℚ) / 1152921504606846976, (1540976577285 : ℚ) / 1152921504606846976⟩], ![⟨(-210871482451795 : ℚ) / 1152921504606846976, (-185795640472987 : ℚ) / 1152921504606846976⟩, ⟨(-324668114834255 : ℚ) / 1152921504606846976, (-148552759390711 : ℚ) / 576460752303423488⟩, ⟨(-36007499107295 : ℚ) / 144115188075855872, (-129756156253815 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.N0ReturnTrace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
