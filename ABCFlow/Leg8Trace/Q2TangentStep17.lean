/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState18
import ABCFlow.Leg8Data.Q2TangentState17
import ABCFlow.Leg8Trace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(889635421187 : ℚ) / 576460752303423488, (2046827218179 : ℚ) / 1152921504606846976⟩, ⟨(-497543721639 : ℚ) / 1152921504606846976, (-405743744333 : ℚ) / 1152921504606846976⟩, ⟨(541157143489 : ℚ) / 288230376151711744, (2358013149875 : ℚ) / 1152921504606846976⟩], ![⟨(-56187127935715 : ℚ) / 576460752303423488, (-96369588787295 : ℚ) / 1152921504606846976⟩, ⟨(-28712200855687 : ℚ) / 72057594037927936, (-431807944112855 : ℚ) / 1152921504606846976⟩, ⟨(-106695565946073 : ℚ) / 288230376151711744, (-399274880853829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg8Trace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
