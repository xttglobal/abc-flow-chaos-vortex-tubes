/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState84
import ABCFlow.N0ReturnData.Q1TangentState83
import ABCFlow.N0ReturnTrace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(41908874374531 : ℚ) / 576460752303423488, (24795379466487 : ℚ) / 288230376151711744⟩, ⟨(-42026706743853 : ℚ) / 144115188075855872, (-300309824694909 : ℚ) / 1152921504606846976⟩, ⟨(-23906055213809 : ℚ) / 72057594037927936, (-169820257162083 : ℚ) / 576460752303423488⟩], ![⟨(28479477338711 : ℚ) / 144115188075855872, (292847659835671 : ℚ) / 1152921504606846976⟩, ⟨(-662360255847969 : ℚ) / 576460752303423488, (-1203633364087355 : ℚ) / 1152921504606846976⟩, ⟨(-603068323486791 : ℚ) / 576460752303423488, (-258936069089209 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.N0ReturnTrace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
