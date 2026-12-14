/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState13
import ABCFlow.Leg8Data.Q1TangentState12
import ABCFlow.Leg8Trace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(9773782775 : ℚ) / 18014398509481984, (844875258231 : ℚ) / 1152921504606846976⟩, ⟨(-569544573533 : ℚ) / 576460752303423488, (-240403077173 : ℚ) / 288230376151711744⟩, ⟨(1556305517733 : ℚ) / 1152921504606846976, (1634959786741 : ℚ) / 1152921504606846976⟩], ![⟨(-210657493504773 : ℚ) / 1152921504606846976, (-23200836699245 : ℚ) / 144115188075855872⟩, ⟨(-324617544490395 : ℚ) / 1152921504606846976, (-18560424427519 : ℚ) / 72057594037927936⟩, ⟨(-289016963544059 : ℚ) / 1152921504606846976, (-260444512499509 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg8Trace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
