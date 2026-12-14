/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState124
import ABCFlow.N0ReturnData.Q3TangentState123
import ABCFlow.N0ReturnTrace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(178061168314647 : ℚ) / 576460752303423488, (52840461161957 : ℚ) / 144115188075855872⟩, ⟨(27087600852857 : ℚ) / 144115188075855872, (71672215952313 : ℚ) / 288230376151711744⟩, ⟨(-252711167763637 : ℚ) / 576460752303423488, (-439877284301965 : ℚ) / 1152921504606846976⟩], ![⟨(391354309360181 : ℚ) / 288230376151711744, (1878814946852651 : ℚ) / 1152921504606846976⟩, ⟨(1052351016902439 : ℚ) / 1152921504606846976, (1375567098070335 : ℚ) / 1152921504606846976⟩, ⟨(-2227653625995311 : ℚ) / 1152921504606846976, (-1900543004181885 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.N0ReturnTrace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
