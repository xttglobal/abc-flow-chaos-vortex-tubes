/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState23
import ABCFlow.N0ReturnData.Q1TangentState22
import ABCFlow.N0ReturnTrace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1608366877707 : ℚ) / 576460752303423488, (455470356227 : ℚ) / 144115188075855872⟩, ⟨(-451711605633 : ℚ) / 1152921504606846976, (-188157580753 : ℚ) / 576460752303423488⟩, ⟨(3213032589725 : ℚ) / 1152921504606846976, (3536783083207 : ℚ) / 1152921504606846976⟩], ![⟨(-26420255720027 : ℚ) / 576460752303423488, (-21545952003467 : ℚ) / 576460752303423488⟩, ⟨(-297756261041313 : ℚ) / 576460752303423488, (-568031920790185 : ℚ) / 1152921504606846976⟩, ⟨(-278602546107179 : ℚ) / 576460752303423488, (-531049066268581 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.N0ReturnTrace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
