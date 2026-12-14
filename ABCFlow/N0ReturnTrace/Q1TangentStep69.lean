/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState70
import ABCFlow.N0ReturnData.Q1TangentState69
import ABCFlow.N0ReturnTrace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(352860390849075 : ℚ) / 1152921504606846976, (50654585762333 : ℚ) / 144115188075855872⟩, ⟨(-392576739833645 : ℚ) / 1152921504606846976, (-85692294199653 : ℚ) / 288230376151711744⟩, ⟨(74767765613555 : ℚ) / 576460752303423488, (209380374278989 : ℚ) / 1152921504606846976⟩], ![⟨(218539684504387 : ℚ) / 144115188075855872, (2063725144747921 : ℚ) / 1152921504606846976⟩, ⟨(-2327421968747033 : ℚ) / 1152921504606846976, (-502493541620471 : ℚ) / 288230376151711744⟩, ⟨(1201860343200269 : ℚ) / 1152921504606846976, (379730678437391 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.N0ReturnTrace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
