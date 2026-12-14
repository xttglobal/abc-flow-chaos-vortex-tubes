/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState58
import ABCFlow.Leg3Data.Q3TangentState57
import ABCFlow.Leg3Trace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(436310099303545 : ℚ) / 1152921504606846976, (488986708824567 : ℚ) / 1152921504606846976⟩, ⟨(-214706223293907 : ℚ) / 576460752303423488, (-23544714990373 : ℚ) / 72057594037927936⟩, ⟨(167693758788143 : ℚ) / 576460752303423488, (377616471441701 : ℚ) / 1152921504606846976⟩], ![⟨(2713464002421043 : ℚ) / 1152921504606846976, (1526891150663069 : ℚ) / 576460752303423488⟩, ⟨(-3115233716870261 : ℚ) / 1152921504606846976, (-2780073071877913 : ℚ) / 1152921504606846976⟩, ⟨(2035111832743361 : ℚ) / 1152921504606846976, (2356229560246037 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg3Trace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
