/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState59
import ABCFlow.Leg2Data.Q3TangentState58
import ABCFlow.Leg2Trace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(129439347552393 : ℚ) / 288230376151711744, (573579024091545 : ℚ) / 1152921504606846976⟩, ⟨(-511514619551299 : ℚ) / 1152921504606846976, (-455565359775919 : ℚ) / 1152921504606846976⟩, ⟨(398739041892841 : ℚ) / 1152921504606846976, (55414091573677 : ℚ) / 144115188075855872⟩], ![⟨(382277779501261 : ℚ) / 144115188075855872, (3400404648816653 : ℚ) / 1152921504606846976⟩, ⟨(-1732752300844571 : ℚ) / 576460752303423488, (-3126979694746855 : ℚ) / 1152921504606846976⟩, ⟨(2359596046426529 : ℚ) / 1152921504606846976, (1341425228218161 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg2Trace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
