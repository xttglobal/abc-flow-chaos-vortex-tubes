/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState44
import ABCFlow.N0ReturnData.Q1TangentState43
import ABCFlow.N0ReturnTrace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(60243311573649 : ℚ) / 1152921504606846976, (17616329488545 : ℚ) / 288230376151711744⟩, ⟨(-22799242403415 : ℚ) / 576460752303423488, (-37802085389723 : ℚ) / 1152921504606846976⟩, ⟨(10342022290845 : ℚ) / 288230376151711744, (6079932132221 : ℚ) / 144115188075855872⟩], ![⟨(302020738125085 : ℚ) / 1152921504606846976, (358688741546525 : ℚ) / 1152921504606846976⟩, ⟨(-53706636278313 : ℚ) / 72057594037927936, (-837428220554441 : ℚ) / 1152921504606846976⟩, ⟨(-377471225901077 : ℚ) / 1152921504606846976, (-77203640366919 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.N0ReturnTrace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
