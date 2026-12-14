/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState85
import ABCFlow.Leg8Data.Q3TangentState84
import ABCFlow.Leg8Trace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(9302568742575 : ℚ) / 144115188075855872, (46460270184731 : ℚ) / 576460752303423488⟩, ⟨(-100509291692035 : ℚ) / 288230376151711744, (-44560103359407 : ℚ) / 144115188075855872⟩, ⟨(-227898871279031 : ℚ) / 576460752303423488, (-405411060637801 : ℚ) / 1152921504606846976⟩], ![⟨(87565379618421 : ℚ) / 576460752303423488, (61372251893773 : ℚ) / 288230376151711744⟩, ⟨(-369298986552523 : ℚ) / 288230376151711744, (-1327423896604993 : ℚ) / 1152921504606846976⟩, ⟨(-695399188128025 : ℚ) / 576460752303423488, (-1202764582735361 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg8Trace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
