/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState88
import ABCFlow.N0ReturnData.Q1TangentState87
import ABCFlow.N0ReturnTrace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(363439979471 : ℚ) / 576460752303423488, (26621087191787 : ℚ) / 1152921504606846976⟩, ⟨(-556101032308713 : ℚ) / 1152921504606846976, (-243640724516251 : ℚ) / 576460752303423488⟩, ⟨(-37831607955261 : ℚ) / 72057594037927936, (-538856408611689 : ℚ) / 1152921504606846976⟩], ![⟨(-8975545449507 : ℚ) / 144115188075855872, (18993681222261 : ℚ) / 1152921504606846976⟩, ⟨(-129422779167689 : ℚ) / 72057594037927936, (-1822890622420219 : ℚ) / 1152921504606846976⟩, ⟨(-1015883266259933 : ℚ) / 576460752303423488, (-1777145251133087 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.N0ReturnTrace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
