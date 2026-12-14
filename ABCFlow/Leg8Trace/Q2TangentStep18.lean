/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState19
import ABCFlow.Leg8Data.Q2TangentState18
import ABCFlow.Leg8Trace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1023277291483 : ℚ) / 576460752303423488, (1168819327205 : ℚ) / 576460752303423488⟩, ⟨(-429220605623 : ℚ) / 1152921504606846976, (-359157728341 : ℚ) / 1152921504606846976⟩, ⟨(589398320459 : ℚ) / 288230376151711744, (644296520935 : ℚ) / 288230376151711744⟩], ![⟨(-97937790990485 : ℚ) / 1152921504606846976, (-20887660575209 : ℚ) / 288230376151711744⟩, ⟨(-243570321182809 : ℚ) / 576460752303423488, (-57411929734623 : ℚ) / 144115188075855872⟩, ⟨(-56756903261689 : ℚ) / 144115188075855872, (-213295818408063 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg8Trace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
