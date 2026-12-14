/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState37
import ABCFlow.Leg8Data.Q0TangentState36
import ABCFlow.Leg8Trace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(2765526422539 : ℚ) / 144115188075855872, (25633657186499 : ℚ) / 1152921504606846976⟩, ⟨(-6298562595829 : ℚ) / 576460752303423488, (-10292814081957 : ℚ) / 1152921504606846976⟩, ⟨(15620771621887 : ℚ) / 1152921504606846976, (17879080001819 : ℚ) / 1152921504606846976⟩], ![⟨(42367376433301 : ℚ) / 576460752303423488, (103551066955899 : ℚ) / 1152921504606846976⟩, ⟨(-403443244092745 : ℚ) / 576460752303423488, (-200563253968405 : ℚ) / 288230376151711744⟩, ⟨(-661989241694165 : ℚ) / 1152921504606846976, (-640335567013549 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg8Trace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
