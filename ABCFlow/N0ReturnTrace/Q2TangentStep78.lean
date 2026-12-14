/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState79
import ABCFlow.N0ReturnData.Q2TangentState78
import ABCFlow.N0ReturnTrace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(9164604450049 : ℚ) / 72057594037927936, (160925360058199 : ℚ) / 1152921504606846976⟩, ⟨(-55002107069951 : ℚ) / 288230376151711744, (-106223038757989 : ℚ) / 576460752303423488⟩, ⟨(-198155628923183 : ℚ) / 1152921504606846976, (-20628923291669 : ℚ) / 144115188075855872⟩], ![⟨(130181605102175 : ℚ) / 288230376151711744, (606399845490173 : ℚ) / 1152921504606846976⟩, ⟨(-257117250935533 : ℚ) / 288230376151711744, (-495891228451385 : ℚ) / 576460752303423488⟩, ⟨(-478407457295135 : ℚ) / 1152921504606846976, (-41123410234031 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.N0ReturnTrace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
