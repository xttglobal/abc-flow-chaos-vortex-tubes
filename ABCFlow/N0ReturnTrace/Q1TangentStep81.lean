/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState82
import ABCFlow.N0ReturnData.Q1TangentState81
import ABCFlow.N0ReturnTrace.Q1Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(111612710772349 : ℚ) / 1152921504606846976, (3887601037481 : ℚ) / 36028797018963968⟩, ⟨(-271981491328165 : ℚ) / 1152921504606846976, (-1942542208961 : ℚ) / 9007199254740992⟩, ⟨(-301421049752477 : ℚ) / 1152921504606846976, (-264832190095557 : ℚ) / 1152921504606846976⟩], ![⟨(85967800731051 : ℚ) / 288230376151711744, (407958591673097 : ℚ) / 1152921504606846976⟩, ⟨(-562502176357035 : ℚ) / 576460752303423488, (-263763133120009 : ℚ) / 288230376151711744⟩, ⟨(-893888955482703 : ℚ) / 1152921504606846976, (-23244077367879 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.N0ReturnTrace.Q1.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
