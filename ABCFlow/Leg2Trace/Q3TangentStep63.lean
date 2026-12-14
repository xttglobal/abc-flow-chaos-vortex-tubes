/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState64
import ABCFlow.Leg2Data.Q3TangentState63
import ABCFlow.Leg2Trace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(304576560747529 : ℚ) / 576460752303423488, (319179279773219 : ℚ) / 576460752303423488⟩, ⟨(-599909449614643 : ℚ) / 1152921504606846976, (-577638383717283 : ℚ) / 1152921504606846976⟩, ⟨(225006001892639 : ℚ) / 576460752303423488, (481667046388047 : ℚ) / 1152921504606846976⟩], ![⟨(888303710271635 : ℚ) / 288230376151711744, (3754273560466503 : ℚ) / 1152921504606846976⟩, ⟨(-3939845565503293 : ℚ) / 1152921504606846976, (-1885452344357599 : ℚ) / 576460752303423488⟩, ⟨(2934558753025033 : ℚ) / 1152921504606846976, (3096256643621891 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg2Trace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
