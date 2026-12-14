/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState126
import ABCFlow.Leg7Data.Q0TangentState125
import ABCFlow.Leg7Trace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(456398375613213 : ℚ) / 1152921504606846976, (135730666126529 : ℚ) / 288230376151711744⟩, ⟨(303246394462155 : ℚ) / 1152921504606846976, (390927962074989 : ℚ) / 1152921504606846976⟩, ⟨(-158174192511787 : ℚ) / 288230376151711744, (-273239256176733 : ℚ) / 576460752303423488⟩], ![⟨(1938397185599911 : ℚ) / 1152921504606846976, (2340109543447477 : ℚ) / 1152921504606846976⟩, ⟨(1390125876021841 : ℚ) / 1152921504606846976, (1790176391244371 : ℚ) / 1152921504606846976⟩, ⟨(-1357103651383533 : ℚ) / 576460752303423488, (-2293694361609711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg7Trace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
