/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState29
import ABCFlow.N0ReturnData.Q2TangentState28
import ABCFlow.N0ReturnTrace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(6883449678043 : ℚ) / 1152921504606846976, (1964516413419 : ℚ) / 288230376151711744⟩, ⟨(-2058921263219 : ℚ) / 1152921504606846976, (-800637091105 : ℚ) / 576460752303423488⟩, ⟨(1453098720847 : ℚ) / 288230376151711744, (50436134405 : ℚ) / 9007199254740992⟩], ![⟨(-1858550546135 : ℚ) / 576460752303423488, (278856469829 : ℚ) / 72057594037927936⟩, ⟨(-732134487381513 : ℚ) / 1152921504606846976, (-44456667672475 : ℚ) / 72057594037927936⟩, ⟨(-673932934023323 : ℚ) / 1152921504606846976, (-328683270528759 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.N0ReturnTrace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
