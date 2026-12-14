/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState60
import ABCFlow.N0ReturnData.Q2TangentState59
import ABCFlow.N0ReturnTrace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(303090765204803 : ℚ) / 576460752303423488, (661691739756037 : ℚ) / 1152921504606846976⟩, ⟨(-599287539489431 : ℚ) / 1152921504606846976, (-135423860530917 : ℚ) / 288230376151711744⟩, ⟨(116857756823243 : ℚ) / 288230376151711744, (63927389769945 : ℚ) / 144115188075855872⟩], ![⟨(1665946526680231 : ℚ) / 576460752303423488, (3648124294931735 : ℚ) / 1152921504606846976⟩, ⟨(-1867190688304791 : ℚ) / 576460752303423488, (-3410301010873951 : ℚ) / 1152921504606846976⟩, ⟨(2626460871287545 : ℚ) / 1152921504606846976, (2928910569333295 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.N0ReturnTrace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
