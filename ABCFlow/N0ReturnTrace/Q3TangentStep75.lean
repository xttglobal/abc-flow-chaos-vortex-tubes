/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState76
import ABCFlow.N0ReturnData.Q3TangentState75
import ABCFlow.N0ReturnTrace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(187255336166493 : ℚ) / 1152921504606846976, (52313000071721 : ℚ) / 288230376151711744⟩, ⟨(-225059143693287 : ℚ) / 1152921504606846976, (-210853575449741 : ℚ) / 1152921504606846976⟩, ⟨(-25116204261819 : ℚ) / 288230376151711744, (-62817207995517 : ℚ) / 1152921504606846976⟩], ![⟨(380242684157161 : ℚ) / 576460752303423488, (224043433814051 : ℚ) / 288230376151711744⟩, ⟨(-150067466310399 : ℚ) / 144115188075855872, (-541898808369309 : ℚ) / 576460752303423488⟩, ⟨(-45003598025867 : ℚ) / 1152921504606846976, (137387728064877 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.N0ReturnTrace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
