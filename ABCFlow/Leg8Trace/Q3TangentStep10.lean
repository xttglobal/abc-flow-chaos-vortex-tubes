/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState11
import ABCFlow.Leg8Data.Q3TangentState10
import ABCFlow.Leg8Trace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(192145346543 : ℚ) / 1152921504606846976, (408731257965 : ℚ) / 1152921504606846976⟩, ⟨(-745660534455 : ℚ) / 576460752303423488, (-653246159363 : ℚ) / 576460752303423488⟩, ⟨(722525659013 : ℚ) / 576460752303423488, (1494934853991 : ℚ) / 1152921504606846976⟩], ![⟨(-260620176665953 : ℚ) / 1152921504606846976, (-234402368853803 : ℚ) / 1152921504606846976⟩, ⟨(-270642719706127 : ℚ) / 1152921504606846976, (-239800450439477 : ℚ) / 1152921504606846976⟩, ⟨(-232348315075659 : ℚ) / 1152921504606846976, (-101739701436529 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg8Trace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
