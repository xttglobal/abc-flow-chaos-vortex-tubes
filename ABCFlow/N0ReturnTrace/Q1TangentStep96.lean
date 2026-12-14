/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState97
import ABCFlow.N0ReturnData.Q1TangentState96
import ABCFlow.N0ReturnTrace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-255618375492229 : ℚ) / 1152921504606846976, (-234602989794405 : ℚ) / 1152921504606846976⟩, ⟨(-611260291995137 : ℚ) / 576460752303423488, (-587086992978191 : ℚ) / 576460752303423488⟩, ⟨(-1270954550658165 : ℚ) / 1152921504606846976, (-1216954551017851 : ℚ) / 1152921504606846976⟩], ![⟨(-109108234348245 : ℚ) / 144115188075855872, (-809225988063165 : ℚ) / 1152921504606846976⟩, ⟨(-2201990183233663 : ℚ) / 576460752303423488, (-526381768315133 : ℚ) / 144115188075855872⟩, ⟨(-4445499020098863 : ℚ) / 1152921504606846976, (-1056220782950203 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.N0ReturnTrace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
