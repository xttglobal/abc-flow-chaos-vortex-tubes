/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState125
import ABCFlow.N0ReturnData.Q1TangentState124
import ABCFlow.N0ReturnTrace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(414488272815583 : ℚ) / 1152921504606846976, (490092247943401 : ℚ) / 1152921504606846976⟩, ⟨(279555768399077 : ℚ) / 1152921504606846976, (355988568029057 : ℚ) / 1152921504606846976⟩, ⟨(-570017877274763 : ℚ) / 1152921504606846976, (-495151772183209 : ℚ) / 1152921504606846976⟩], ![⟨(1808517818971595 : ℚ) / 1152921504606846976, (2163745844264321 : ℚ) / 1152921504606846976⟩, ⟨(1319555475048873 : ℚ) / 1152921504606846976, (1673130878632323 : ℚ) / 1152921504606846976⟩, ⟨(-1255789350653383 : ℚ) / 576460752303423488, (-535621815163117 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.N0ReturnTrace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
