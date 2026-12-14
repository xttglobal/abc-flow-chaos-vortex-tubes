/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState22
import ABCFlow.N0ReturnData.Q1TangentState21
import ABCFlow.N0ReturnTrace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2839566349745 : ℚ) / 1152921504606846976, (3217353739989 : ℚ) / 1152921504606846976⟩, ⟨(-376405964525 : ℚ) / 1152921504606846976, (-168258410331 : ℚ) / 576460752303423488⟩, ⟨(2922810834591 : ℚ) / 1152921504606846976, (1606832529675 : ℚ) / 576460752303423488⟩], ![⟨(-62616373056497 : ℚ) / 1152921504606846976, (-51979147085661 : ℚ) / 1152921504606846976⟩, ⟨(-568656876124447 : ℚ) / 1152921504606846976, (-270467267984141 : ℚ) / 576460752303423488⟩, ⟨(-531969601332725 : ℚ) / 1152921504606846976, (-505278559681615 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.N0ReturnTrace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
