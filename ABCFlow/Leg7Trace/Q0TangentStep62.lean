/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState63
import ABCFlow.Leg7Data.Q0TangentState62
import ABCFlow.Leg7Trace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(380990546250167 : ℚ) / 576460752303423488, (799049946866225 : ℚ) / 1152921504606846976⟩, ⟨(-371438900654057 : ℚ) / 576460752303423488, (-699283135839355 : ℚ) / 1152921504606846976⟩, ⟨(585012600298879 : ℚ) / 1152921504606846976, (612354445555755 : ℚ) / 1152921504606846976⟩], ![⟨(4055551701529383 : ℚ) / 1152921504606846976, (4260188883762949 : ℚ) / 1152921504606846976⟩, ⟨(-2211310622674519 : ℚ) / 576460752303423488, (-4187501161422051 : ℚ) / 1152921504606846976⟩, ⟨(3285241918262063 : ℚ) / 1152921504606846976, (1747274357836583 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg7Trace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
