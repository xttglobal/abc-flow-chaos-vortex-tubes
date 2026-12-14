/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState51
import ABCFlow.Leg3Data.Q1TangentState50
import ABCFlow.Leg3Trace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(157623374744769 : ℚ) / 1152921504606846976, (46151554482799 : ℚ) / 288230376151711744⟩, ⟨(-71042919996117 : ℚ) / 576460752303423488, (-29675196020867 : ℚ) / 288230376151711744⟩, ⟨(57321245997117 : ℚ) / 576460752303423488, (67798122629985 : ℚ) / 576460752303423488⟩], ![⟨(950304365383837 : ℚ) / 1152921504606846976, (1121276394667313 : ℚ) / 1152921504606846976⟩, ⟨(-676603593849133 : ℚ) / 576460752303423488, (-610583767283901 : ℚ) / 576460752303423488⟩, ⟨(169564536024097 : ℚ) / 576460752303423488, (254652998937885 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg3Trace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
