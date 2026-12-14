/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState63
import ABCFlow.N0ReturnData.Q2TangentState62
import ABCFlow.N0ReturnTrace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(681613690957997 : ℚ) / 1152921504606846976, (694060861354293 : ℚ) / 1152921504606846976⟩, ⟨(-652345392534111 : ℚ) / 1152921504606846976, (-633882560366069 : ℚ) / 1152921504606846976⟩, ⟨(513792728337307 : ℚ) / 1152921504606846976, (132544403410167 : ℚ) / 288230376151711744⟩], ![⟨(1859350388203091 : ℚ) / 576460752303423488, (119084296931391 : ℚ) / 36028797018963968⟩, ⟨(-3983160739650899 : ℚ) / 1152921504606846976, (-3887978704795373 : ℚ) / 1152921504606846976⟩, ⟨(3057290748993139 : ℚ) / 1152921504606846976, (3136698455042065 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.N0ReturnTrace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
