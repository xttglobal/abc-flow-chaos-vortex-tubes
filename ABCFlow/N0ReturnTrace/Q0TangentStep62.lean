/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState63
import ABCFlow.N0ReturnData.Q0TangentState62
import ABCFlow.N0ReturnTrace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(680000230158807 : ℚ) / 1152921504606846976, (346391697405951 : ℚ) / 576460752303423488⟩, ⟨(-650907453714611 : ℚ) / 1152921504606846976, (-632837574220411 : ℚ) / 1152921504606846976⟩, ⟨(512424356568959 : ℚ) / 1152921504606846976, (264546727057597 : ℚ) / 576460752303423488⟩], ![⟨(1845388499268509 : ℚ) / 576460752303423488, (1892159295364267 : ℚ) / 576460752303423488⟩, ⟨(-247266408710065 : ℚ) / 72057594037927936, (-3863877786521201 : ℚ) / 1152921504606846976⟩, ⟨(3037646868183997 : ℚ) / 1152921504606846976, (3114834862582307 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.N0ReturnTrace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
