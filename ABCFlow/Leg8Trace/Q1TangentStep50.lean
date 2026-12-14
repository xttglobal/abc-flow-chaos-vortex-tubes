/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState51
import ABCFlow.Leg8Data.Q1TangentState50
import ABCFlow.Leg8Trace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(192196463604873 : ℚ) / 1152921504606846976, (112540371792529 : ℚ) / 576460752303423488⟩, ⟨(-21619830294005 : ℚ) / 144115188075855872, (-9030560057105 : ℚ) / 72057594037927936⟩, ⟨(69750491135095 : ℚ) / 576460752303423488, (82491626521613 : ℚ) / 576460752303423488⟩], ![⟨(963193876816321 : ℚ) / 1152921504606846976, (568219754310709 : ℚ) / 576460752303423488⟩, ⟨(-685492661512769 : ℚ) / 576460752303423488, (-309317739593321 : ℚ) / 288230376151711744⟩, ⟨(170542189074969 : ℚ) / 576460752303423488, (256609649661245 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg8Trace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
