/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState35
import ABCFlow.N0ReturnData.Q1TangentState34
import ABCFlow.N0ReturnTrace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(15654029015547 : ℚ) / 1152921504606846976, (18076810691315 : ℚ) / 1152921504606846976⟩, ⟨(-7948892255171 : ℚ) / 1152921504606846976, (-6440304425711 : ℚ) / 1152921504606846976⟩, ⟨(5710089339797 : ℚ) / 576460752303423488, (12957239648069 : ℚ) / 1152921504606846976⟩], ![⟨(6912371017041 : ℚ) / 144115188075855872, (34835181296995 : ℚ) / 576460752303423488⟩, ⟨(-795021719436471 : ℚ) / 1152921504606846976, (-393614668223273 : ℚ) / 576460752303423488⟩, ⟨(-42648335272747 : ℚ) / 72057594037927936, (-670663246490417 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.N0ReturnTrace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
