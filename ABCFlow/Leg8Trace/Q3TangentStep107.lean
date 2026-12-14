/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState108
import ABCFlow.Leg8Data.Q3TangentState107
import ABCFlow.Leg8Trace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-50142644331945 : ℚ) / 1152921504606846976, (-11360110736297 : ℚ) / 576460752303423488⟩, ⟨(-2043988486979 : ℚ) / 4503599627370496, (-223658991474033 : ℚ) / 576460752303423488⟩, ⟨(-582576327486755 : ℚ) / 1152921504606846976, (-126232823269557 : ℚ) / 288230376151711744⟩], ![⟨(-13950986539651 : ℚ) / 288230376151711744, (40674817339807 : ℚ) / 1152921504606846976⟩, ⟨(-902450373592883 : ℚ) / 576460752303423488, (-1533101040782703 : ℚ) / 1152921504606846976⟩, ⟨(-973259321234851 : ℚ) / 576460752303423488, (-1680120832445447 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg8Trace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
