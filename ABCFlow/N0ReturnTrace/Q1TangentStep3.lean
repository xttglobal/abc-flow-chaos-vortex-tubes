/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState4
import ABCFlow.N0ReturnData.Q1TangentState3
import ABCFlow.N0ReturnTrace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-373273993681 : ℚ) / 576460752303423488, (-346935696703 : ℚ) / 576460752303423488⟩, ⟨(-2032776591533 : ℚ) / 1152921504606846976, (-980895870459 : ℚ) / 576460752303423488⟩, ⟨(652784355255 : ℚ) / 1152921504606846976, (864190152897 : ℚ) / 1152921504606846976⟩], ![⟨(-94414426805173 : ℚ) / 288230376151711744, (-373548310555343 : ℚ) / 1152921504606846976⟩, ⟨(-5301678170957 : ℚ) / 576460752303423488, (19024529954813 : ℚ) / 576460752303423488⟩, ⟨(-55230989308325 : ℚ) / 1152921504606846976, (-39167595647385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.N0ReturnTrace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
