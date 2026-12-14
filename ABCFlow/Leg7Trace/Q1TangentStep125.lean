/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState126
import ABCFlow.Leg7Data.Q1TangentState125
import ABCFlow.Leg7Trace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(228053248425243 : ℚ) / 576460752303423488, (16958639349453 : ℚ) / 36028797018963968⟩, ⟨(75691375935885 : ℚ) / 288230376151711744, (195259169236385 : ℚ) / 576460752303423488⟩, ⟨(-632568392789909 : ℚ) / 1152921504606846976, (-546291583582941 : ℚ) / 1152921504606846976⟩], ![⟨(486089023222289 : ℚ) / 288230376151711744, (2347689536997081 : ℚ) / 1152921504606846976⟩, ⟨(1392878029264657 : ℚ) / 1152921504606846976, (1794650153286657 : ℚ) / 1152921504606846976⟩, ⟨(-680883445570765 : ℚ) / 288230376151711744, (-2301298878780823 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg7Trace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
