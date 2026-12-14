/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState110
import ABCFlow.N0ReturnData.Q1TangentState109
import ABCFlow.N0ReturnTrace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-1709722299093 : ℚ) / 1152921504606846976, (9725541360127 : ℚ) / 576460752303423488⟩, ⟨(-366158251489249 : ℚ) / 1152921504606846976, (-310792506891087 : ℚ) / 1152921504606846976⟩, ⟨(-425432297602963 : ℚ) / 1152921504606846976, (-46620630602791 : ℚ) / 144115188075855872⟩], ![⟨(13305658145589 : ℚ) / 144115188075855872, (183933701789167 : ℚ) / 1152921504606846976⟩, ⟨(-663916095120099 : ℚ) / 576460752303423488, (-1115447364993627 : ℚ) / 1152921504606846976⟩, ⟨(-1511795847551473 : ℚ) / 1152921504606846976, (-1324205021399475 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.N0ReturnTrace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
