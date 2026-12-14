/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState6
import ABCFlow.N0ReturnData.Q1TangentState5
import ABCFlow.N0ReturnTrace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-615274953335 : ℚ) / 1152921504606846976, (-505041537727 : ℚ) / 1152921504606846976⟩, ⟨(-2006699455715 : ℚ) / 1152921504606846976, (-1952555328025 : ℚ) / 1152921504606846976⟩, ⟨(986238894497 : ℚ) / 1152921504606846976, (570015906479 : ℚ) / 576460752303423488⟩], ![⟨(-182526800335511 : ℚ) / 576460752303423488, (-351462392987487 : ℚ) / 1152921504606846976⟩, ⟨(-25371436804841 : ℚ) / 288230376151711744, (-428989329293 : ℚ) / 9007199254740992⟩, ⟨(-95517541042643 : ℚ) / 1152921504606846976, (-73837678829383 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.N0ReturnTrace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
