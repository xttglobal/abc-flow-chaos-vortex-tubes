/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState63
import ABCFlow.N0ReturnData.Q3TangentState62
import ABCFlow.N0ReturnTrace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(682425109809545 : ℚ) / 1152921504606846976, (347351368655891 : ℚ) / 576460752303423488⟩, ⟨(-653068182353183 : ℚ) / 1152921504606846976, (-317203809369555 : ℚ) / 576460752303423488⟩, ⟨(514481017312845 : ℚ) / 1152921504606846976, (530722533367635 : ℚ) / 1152921504606846976⟩], ![⟨(3732730580024355 : ℚ) / 1152921504606846976, (1911969554393899 : ℚ) / 576460752303423488⟩, ⟨(-3996668790916545 : ℚ) / 1152921504606846976, (-3900072424506345 : ℚ) / 1152921504606846976⟩, ⟨(191697084461535 : ℚ) / 72057594037927936, (393460590194461 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.N0ReturnTrace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
