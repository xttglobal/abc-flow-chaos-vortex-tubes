/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState123
import ABCFlow.Leg3Data.Q1TangentState122
import ABCFlow.Leg3Trace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(265415228087919 : ℚ) / 1152921504606846976, (78756878172243 : ℚ) / 288230376151711744⟩, ⟨(67980767421191 : ℚ) / 576460752303423488, (190856580840045 : ℚ) / 1152921504606846976⟩, ⟨(-97871906994105 : ℚ) / 288230376151711744, (-343858542330609 : ℚ) / 1152921504606846976⟩], ![⟨(1306536763736605 : ℚ) / 1152921504606846976, (391496912640205 : ℚ) / 288230376151711744⟩, ⟨(96038643609179 : ℚ) / 144115188075855872, (1048716314130535 : ℚ) / 1152921504606846976⟩, ⟨(-955754189737163 : ℚ) / 576460752303423488, (-1642304921074465 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg3Trace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
