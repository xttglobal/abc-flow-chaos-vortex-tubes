/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState14
import ABCFlow.Leg2Data.Q1TangentState13
import ABCFlow.Leg2Trace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(740146289233 : ℚ) / 1152921504606846976, (934625266123 : ℚ) / 1152921504606846976⟩, ⟨(-425935548983 : ℚ) / 576460752303423488, (-353526105111 : ℚ) / 576460752303423488⟩, ⟨(716630633149 : ℚ) / 576460752303423488, (1520010820237 : ℚ) / 1152921504606846976⟩], ![⟨(-187596382111219 : ℚ) / 1152921504606846976, (-82054074177317 : ℚ) / 576460752303423488⟩, ⟨(-351029688986053 : ℚ) / 1152921504606846976, (-81041463987975 : ℚ) / 288230376151711744⟩, ⟨(-157950661809291 : ℚ) / 576460752303423488, (-287686206902439 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg2Trace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
