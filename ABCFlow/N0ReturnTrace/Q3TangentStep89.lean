/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState90
import ABCFlow.N0ReturnData.Q3TangentState89
import ABCFlow.N0ReturnTrace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-58491407079157 : ℚ) / 1152921504606846976, (-26267636417323 : ℚ) / 1152921504606846976⟩, ⟨(-718088454518871 : ℚ) / 1152921504606846976, (-315622824166037 : ℚ) / 576460752303423488⟩, ⟨(-379832550378339 : ℚ) / 576460752303423488, (-677314039802131 : ℚ) / 1152921504606846976⟩], ![⟨(-271744096296535 : ℚ) / 1152921504606846976, (-162955120866293 : ℚ) / 1152921504606846976⟩, ⟨(-1327960128643219 : ℚ) / 576460752303423488, (-2336862705808155 : ℚ) / 1152921504606846976⟩, ⟨(-2614792439194427 : ℚ) / 1152921504606846976, (-574839869789337 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.N0ReturnTrace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
