/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState22
import ABCFlow.N0ReturnData.Q3TangentState21
import ABCFlow.N0ReturnTrace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2838707859003 : ℚ) / 1152921504606846976, (3216286252373 : ℚ) / 1152921504606846976⟩, ⟨(-376332336891 : ℚ) / 1152921504606846976, (-336584467235 : ℚ) / 1152921504606846976⟩, ⟨(2921781091163 : ℚ) / 1152921504606846976, (803126954817 : ℚ) / 288230376151711744⟩], ![⟨(-62529168295025 : ℚ) / 1152921504606846976, (-25942176384399 : ℚ) / 576460752303423488⟩, ⟨(-568944084284981 : ℚ) / 1152921504606846976, (-270589589095217 : ℚ) / 576460752303423488⟩, ⟨(-133059148397419 : ℚ) / 288230376151711744, (-252758618410451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.N0ReturnTrace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
