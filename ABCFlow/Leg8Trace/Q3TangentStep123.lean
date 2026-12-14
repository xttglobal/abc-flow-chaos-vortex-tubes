/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState124
import ABCFlow.Leg8Data.Q3TangentState123
import ABCFlow.Leg8Trace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(5874011631473 : ℚ) / 18014398509481984, (111769100296607 : ℚ) / 288230376151711744⟩, ⟨(112799898371549 : ℚ) / 576460752303423488, (300596729236901 : ℚ) / 1152921504606846976⟩, ⟨(-536163236935569 : ℚ) / 1152921504606846976, (-233031342063819 : ℚ) / 576460752303423488⟩], ![⟨(1554043140689101 : ℚ) / 1152921504606846976, (14605038450699 : ℚ) / 9007199254740992⟩, ⟨(1032495271671903 : ℚ) / 1152921504606846976, (1358634297918141 : ℚ) / 1152921504606846976⟩, ⟨(-2221084602244585 : ℚ) / 1152921504606846976, (-945591041614129 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg8Trace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
