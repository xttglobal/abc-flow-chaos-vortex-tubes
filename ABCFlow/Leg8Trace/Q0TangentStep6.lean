/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState7
import ABCFlow.Leg8Data.Q0TangentState6
import ABCFlow.Leg8Trace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-269747109289 : ℚ) / 576460752303423488, (-388686263973 : ℚ) / 1152921504606846976⟩, ⟨(-259841584673 : ℚ) / 144115188075855872, (-986738218427 : ℚ) / 576460752303423488⟩, ⟨(1175340378033 : ℚ) / 1152921504606846976, (651085590029 : ℚ) / 576460752303423488⟩], ![⟨(-175694181335347 : ℚ) / 576460752303423488, (-332861767564203 : ℚ) / 1152921504606846976⟩, ⟨(-141570682417149 : ℚ) / 1152921504606846976, (-97818825195089 : ℚ) / 1152921504606846976⟩, ⟨(-120606219189147 : ℚ) / 1152921504606846976, (-96006529989727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg8Trace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
