/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState15
import ABCFlow.Leg8Data.Q3TangentState14
import ABCFlow.Leg8Trace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(266664633265 : ℚ) / 288230376151711744, (1293990529289 : ℚ) / 1152921504606846976⟩, ⟨(-829323110959 : ℚ) / 1152921504606846976, (-679919077001 : ℚ) / 1152921504606846976⟩, ⟨(1732493114885 : ℚ) / 1152921504606846976, (926585186917 : ℚ) / 576460752303423488⟩], ![⟨(-10365090403769 : ℚ) / 72057594037927936, (-72122579726237 : ℚ) / 576460752303423488⟩, ⟨(-47217639128387 : ℚ) / 144115188075855872, (-350969104802503 : ℚ) / 1152921504606846976⟩, ⟨(-344633523522227 : ℚ) / 1152921504606846976, (-79168847078245 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg8Trace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
