/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState25
import ABCFlow.N0ReturnData.Q1TangentState24
import ABCFlow.N0ReturnTrace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(4127478808685 : ℚ) / 1152921504606846976, (73153705145 : ℚ) / 18014398509481984⟩, ⟨(-183071666001 : ℚ) / 288230376151711744, (-70964747863 : ℚ) / 144115188075855872⟩, ⟨(486954588991 : ℚ) / 144115188075855872, (2148700124913 : ℚ) / 576460752303423488⟩], ![⟨(-2206126394867 : ℚ) / 72057594037927936, (-13406709734045 : ℚ) / 576460752303423488⟩, ⟨(-646730931939567 : ℚ) / 1152921504606846976, (-310218438884627 : ℚ) / 576460752303423488⟩, ⟨(-151025317908419 : ℚ) / 288230376151711744, (-579797181430961 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.N0ReturnTrace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
