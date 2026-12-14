/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState4
import ABCFlow.N0ReturnData.Q2TangentState3
import ABCFlow.N0ReturnTrace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-186643090415 : ℚ) / 288230376151711744, (-693892597415 : ℚ) / 1152921504606846976⟩, ⟨(-1016394777843 : ℚ) / 576460752303423488, (-490450408623 : ℚ) / 288230376151711744⟩, ⟨(652745667873 : ℚ) / 1152921504606846976, (432069642233 : ℚ) / 576460752303423488⟩], ![⟨(-11801603858885 : ℚ) / 36028797018963968, (-373539081260247 : ℚ) / 1152921504606846976⟩, ⟨(-662642341561 : ℚ) / 72057594037927936, (2378073399399 : ℚ) / 72057594037927936⟩, ⟨(-6907635337201 : ℚ) / 144115188075855872, (-19595325443843 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.N0ReturnTrace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
