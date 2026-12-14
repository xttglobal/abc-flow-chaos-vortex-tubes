/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState76
import ABCFlow.N0ReturnData.Q0TangentState75
import ABCFlow.N0ReturnTrace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(93163215734875 : ℚ) / 576460752303423488, (208158336561737 : ℚ) / 1152921504606846976⟩, ⟨(-112068213455497 : ℚ) / 576460752303423488, (-52531173236759 : ℚ) / 288230376151711744⟩, ⟨(-101097252606861 : ℚ) / 1152921504606846976, (-31812891294573 : ℚ) / 576460752303423488⟩], ![⟨(374001516667159 : ℚ) / 576460752303423488, (440888094992835 : ℚ) / 576460752303423488⟩, ⟨(-1185263371498325 : ℚ) / 1152921504606846976, (-1070239747289387 : ℚ) / 1152921504606846976⟩, ⟨(-5569727638937 : ℚ) / 144115188075855872, (33819292316949 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.N0ReturnTrace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
