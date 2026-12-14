/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState89
import ABCFlow.Leg8Data.Q1TangentState88
import ABCFlow.Leg8Trace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-26514461851707 : ℚ) / 1152921504606846976, (1110844294973 : ℚ) / 288230376151711744⟩, ⟨(-671516219693979 : ℚ) / 1152921504606846976, (-588603137827863 : ℚ) / 1152921504606846976⟩, ⟨(-360459158715571 : ℚ) / 576460752303423488, (-40115910611089 : ℚ) / 72057594037927936⟩], ![⟨(-159648843446217 : ℚ) / 1152921504606846976, (-7481850218097 : ℚ) / 144115188075855872⟩, ⟨(-1168051303368087 : ℚ) / 576460752303423488, (-2052997671242255 : ℚ) / 1152921504606846976⟩, ⟨(-143546164331691 : ℚ) / 72057594037927936, (-2012558211041327 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg8Trace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
