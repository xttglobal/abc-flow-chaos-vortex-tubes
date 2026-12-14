/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState97
import ABCFlow.Leg2Data.Q3TangentState96
import ABCFlow.Leg2Trace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-29789480946641 : ℚ) / 144115188075855872, (-218490971344017 : ℚ) / 1152921504606846976⟩, ⟨(-1141464445061193 : ℚ) / 1152921504606846976, (-273900712946953 : ℚ) / 288230376151711744⟩, ⟨(-593208823122439 : ℚ) / 576460752303423488, (-567669383783757 : ℚ) / 576460752303423488⟩], ![⟨(-55022446656251 : ℚ) / 72057594037927936, (-815298253673363 : ℚ) / 1152921504606846976⟩, ⟨(-2221936149418117 : ℚ) / 576460752303423488, (-1061668606185655 : ℚ) / 288230376151711744⟩, ⟨(-4485770236852679 : ℚ) / 1152921504606846976, (-4260922509715143 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg2Trace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
