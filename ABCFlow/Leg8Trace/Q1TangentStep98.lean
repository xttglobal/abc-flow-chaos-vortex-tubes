/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState99
import ABCFlow.Leg8Data.Q1TangentState98
import ABCFlow.Leg8Trace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-135481319787333 : ℚ) / 576460752303423488, (-260509436759227 : ℚ) / 1152921504606846976⟩, ⟨(-639325814220905 : ℚ) / 576460752303423488, (-609221131713835 : ℚ) / 576460752303423488⟩, ⟨(-668752812921155 : ℚ) / 576460752303423488, (-160495397764337 : ℚ) / 144115188075855872⟩], ![⟨(-856654020183431 : ℚ) / 1152921504606846976, (-200151200248991 : ℚ) / 288230376151711744⟩, ⟨(-2168005465870757 : ℚ) / 576460752303423488, (-2054925956890765 : ℚ) / 576460752303423488⟩, ⟨(-4405518399278269 : ℚ) / 1152921504606846976, (-4206082700456667 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg8Trace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
