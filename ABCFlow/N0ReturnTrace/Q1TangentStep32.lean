/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState33
import ABCFlow.N0ReturnData.Q1TangentState32
import ABCFlow.N0ReturnTrace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(11814239371593 : ℚ) / 1152921504606846976, (6795953659237 : ℚ) / 576460752303423488⟩, ⟨(-649912542271 : ℚ) / 144115188075855872, (-4165852953083 : ℚ) / 1152921504606846976⟩, ⟨(8992096961883 : ℚ) / 1152921504606846976, (5058416467459 : ℚ) / 576460752303423488⟩], ![⟨(31814451568423 : ℚ) / 1152921504606846976, (43075705179967 : ℚ) / 1152921504606846976⟩, ⟨(-391405125085895 : ℚ) / 576460752303423488, (-770690013804929 : ℚ) / 1152921504606846976⟩, ⟨(-690993952358077 : ℚ) / 1152921504606846976, (-688144378475305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.N0ReturnTrace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
