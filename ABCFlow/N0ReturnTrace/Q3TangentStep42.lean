/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState43
import ABCFlow.N0ReturnData.Q3TangentState42
import ABCFlow.N0ReturnTrace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(51537034313747 : ℚ) / 1152921504606846976, (60219491336493 : ℚ) / 1152921504606846976⟩, ⟨(-9444707763421 : ℚ) / 288230376151711744, (-31284061933949 : ℚ) / 1152921504606846976⟩, ⟨(8816990661861 : ℚ) / 288230376151711744, (646085109445 : ℚ) / 18014398509481984⟩], ![⟨(255874032320303 : ℚ) / 1152921504606846976, (152121625910325 : ℚ) / 576460752303423488⟩, ⟨(-210148800620801 : ℚ) / 288230376151711744, (-412562730202279 : ℚ) / 576460752303423488⟩, ⟨(-437894655437137 : ℚ) / 1152921504606846976, (-377511725654889 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.N0ReturnTrace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
