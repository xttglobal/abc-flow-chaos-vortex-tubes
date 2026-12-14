/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState110
import ABCFlow.N0ReturnData.Q3TangentState109
import ABCFlow.N0ReturnTrace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-515294430161 : ℚ) / 288230376151711744, (9588451725831 : ℚ) / 576460752303423488⟩, ⟨(-367766595073691 : ℚ) / 1152921504606846976, (-312168177260635 : ℚ) / 1152921504606846976⟩, ⟨(-213522159616819 : ℚ) / 576460752303423488, (-46787562452503 : ℚ) / 144115188075855872⟩], ![⟨(52668306328185 : ℚ) / 576460752303423488, (183731259304493 : ℚ) / 1152921504606846976⟩, ⟨(-1344341828212771 : ℚ) / 1152921504606846976, (-564740762078751 : ℚ) / 576460752303423488⟩, ⟨(-1529558438369403 : ℚ) / 1152921504606846976, (-1339399627293601 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.N0ReturnTrace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
