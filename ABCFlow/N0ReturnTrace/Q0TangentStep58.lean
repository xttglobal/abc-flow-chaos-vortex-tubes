/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState59
import ABCFlow.N0ReturnData.Q0TangentState58
import ABCFlow.N0ReturnTrace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(555943169712069 : ℚ) / 1152921504606846976, (615646092264923 : ℚ) / 1152921504606846976⟩, ⟨(-34328124196559 : ℚ) / 72057594037927936, (-244678931821681 : ℚ) / 576460752303423488⟩, ⟨(52255421723 : ℚ) / 140737488355328, (475732621381355 : ℚ) / 1152921504606846976⟩], ![⟨(1519371536336365 : ℚ) / 576460752303423488, (3377373691571755 : ℚ) / 1152921504606846976⟩, ⟨(-3445731915172675 : ℚ) / 1152921504606846976, (-777607156379395 : ℚ) / 288230376151711744⟩, ⟨(1172914674530467 : ℚ) / 576460752303423488, (2666164966819091 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.N0ReturnTrace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
