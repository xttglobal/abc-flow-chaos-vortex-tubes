/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState127
import ABCFlow.N0ReturnData.Q1TangentState126
import ABCFlow.N0ReturnTrace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(276147939591967 : ℚ) / 576460752303423488, (152657996735273 : ℚ) / 288230376151711744⟩, ⟨(13088190922185 : ℚ) / 36028797018963968, (236865835672451 : ℚ) / 576460752303423488⟩, ⟨(-685698867158757 : ℚ) / 1152921504606846976, (-314023556443053 : ℚ) / 576460752303423488⟩], ![⟨(1204807034705399 : ℚ) / 576460752303423488, (2696055814231377 : ℚ) / 1152921504606846976⟩, ⟨(1927480253653073 : ℚ) / 1152921504606846976, (68539988225007 : ℚ) / 36028797018963968⟩, ⟨(-3042403524281079 : ℚ) / 1152921504606846976, (-687128693169439 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.N0ReturnTrace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
