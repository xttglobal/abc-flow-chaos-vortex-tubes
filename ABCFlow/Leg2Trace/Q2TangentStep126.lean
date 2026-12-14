/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState127
import ABCFlow.Leg2Data.Q2TangentState126
import ABCFlow.Leg2Trace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(128554555996639 : ℚ) / 288230376151711744, (568794550360303 : ℚ) / 1152921504606846976⟩, ⟨(389701415791719 : ℚ) / 1152921504606846976, (110294496173983 : ℚ) / 288230376151711744⟩, ⟨(-638868743623139 : ℚ) / 1152921504606846976, (-585014569072615 : ℚ) / 1152921504606846976⟩], ![⟨(2412748123905303 : ℚ) / 1152921504606846976, (2700097719151671 : ℚ) / 1152921504606846976⟩, ⟨(1928609228518703 : ℚ) / 1152921504606846976, (2195747943967815 : ℚ) / 1152921504606846976⟩, ⟨(-1523772566183273 : ℚ) / 576460752303423488, (-2753008562941637 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg2Trace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
