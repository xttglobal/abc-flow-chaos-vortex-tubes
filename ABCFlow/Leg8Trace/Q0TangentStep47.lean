/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState48
import ABCFlow.Leg8Data.Q0TangentState47
import ABCFlow.Leg8Trace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(59772799180069 : ℚ) / 576460752303423488, (140171226035105 : ℚ) / 1152921504606846976⟩, ⟨(-100657130887527 : ℚ) / 1152921504606846976, (-83744865751027 : ℚ) / 1152921504606846976⟩, ⟨(21081626279429 : ℚ) / 288230376151711744, (99809034584823 : ℚ) / 1152921504606846976⟩], ![⟨(292847589650167 : ℚ) / 576460752303423488, (43340631022869 : ℚ) / 72057594037927936⟩, ⟨(-130939520687103 : ℚ) / 144115188075855872, (-979520071452009 : ℚ) / 1152921504606846976⟩, ⟨(-3337219689695 : ℚ) / 72057594037927936, (61658726858019 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg8Trace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
