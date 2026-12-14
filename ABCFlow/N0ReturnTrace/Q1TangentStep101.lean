/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState102
import ABCFlow.N0ReturnData.Q1TangentState101
import ABCFlow.N0ReturnTrace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-203728354341705 : ℚ) / 1152921504606846976, (-87364064422629 : ℚ) / 576460752303423488⟩, ⟨(-974207255480623 : ℚ) / 1152921504606846976, (-872305768847677 : ℚ) / 1152921504606846976⟩, ⟨(-520593779437085 : ℚ) / 576460752303423488, (-234610064760841 : ℚ) / 288230376151711744⟩], ![⟨(-159070375566775 : ℚ) / 288230376151711744, (-259804497634753 : ℚ) / 576460752303423488⟩, ⟨(-3517752530272005 : ℚ) / 1152921504606846976, (-3135669350635493 : ℚ) / 1152921504606846976⟩, ⟨(-1823596443746473 : ℚ) / 576460752303423488, (-3267292657853243 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.N0ReturnTrace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
