/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState11
import ABCFlow.N0ReturnData.Q2TangentState10
import ABCFlow.N0ReturnTrace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(90804388485 : ℚ) / 576460752303423488, (192645365017 : ℚ) / 576460752303423488⟩, ⟨(-1400552528593 : ℚ) / 1152921504606846976, (-1226414990725 : ℚ) / 1152921504606846976⟩, ⟨(1361313827171 : ℚ) / 1152921504606846976, (1408551780781 : ℚ) / 1152921504606846976⟩], ![⟨(-260879370959079 : ℚ) / 1152921504606846976, (-234641714615025 : ℚ) / 1152921504606846976⟩, ⟨(-270887960547207 : ℚ) / 1152921504606846976, (-240097462403349 : ℚ) / 1152921504606846976⟩, ⟨(-231450369896879 : ℚ) / 1152921504606846976, (-202599608914133 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.N0ReturnTrace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
