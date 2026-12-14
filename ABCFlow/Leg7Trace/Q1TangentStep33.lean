/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState34
import ABCFlow.Leg7Data.Q1TangentState33
import ABCFlow.Leg7Trace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(51616552093 : ℚ) / 4503599627370496, (15199571413329 : ℚ) / 1152921504606846976⟩, ⟨(-6004566782229 : ℚ) / 1152921504606846976, (-302746848521 : ℚ) / 72057594037927936⟩, ⟨(9851920630473 : ℚ) / 1152921504606846976, (11098742056383 : ℚ) / 1152921504606846976⟩], ![⟨(19638669377127 : ℚ) / 576460752303423488, (51142112055139 : ℚ) / 1152921504606846976⟩, ⟨(-856384317954671 : ℚ) / 1152921504606846976, (-842405437566561 : ℚ) / 1152921504606846976⟩, ⟨(-759748822309279 : ℚ) / 1152921504606846976, (-756099624328231 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg7Trace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
