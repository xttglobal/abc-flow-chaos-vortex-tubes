/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState66
import ABCFlow.Leg8Data.Q1TangentState65
import ABCFlow.Leg8Trace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(605553975351181 : ℚ) / 1152921504606846976, (331945479978863 : ℚ) / 576460752303423488⟩, ⟨(-316796169879565 : ℚ) / 576460752303423488, (-580901473960283 : ℚ) / 1152921504606846976⟩, ⟨(416023894775801 : ℚ) / 1152921504606846976, (238658974127985 : ℚ) / 576460752303423488⟩], ![⟨(378553656669943 : ℚ) / 144115188075855872, (3362225465206531 : ℚ) / 1152921504606846976⟩, ⟨(-3602902968726827 : ℚ) / 1152921504606846976, (-1642625588135813 : ℚ) / 576460752303423488⟩, ⟨(2465859928656387 : ℚ) / 1152921504606846976, (2766877565410743 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg8Trace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
