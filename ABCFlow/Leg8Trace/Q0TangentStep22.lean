/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState23
import ABCFlow.Leg8Data.Q0TangentState22
import ABCFlow.Leg8Trace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1707261429951 : ℚ) / 576460752303423488, (483402795075 : ℚ) / 144115188075855872⟩, ⟨(-481161931931 : ℚ) / 1152921504606846976, (-401967395927 : ℚ) / 1152921504606846976⟩, ⟨(3408222386483 : ℚ) / 1152921504606846976, (1875786290553 : ℚ) / 576460752303423488⟩], ![⟨(-52860627586991 : ℚ) / 1152921504606846976, (-43127351642633 : ℚ) / 1152921504606846976⟩, ⟨(-298652175325405 : ℚ) / 576460752303423488, (-142392267413129 : ℚ) / 288230376151711744⟩, ⟨(-559464553476449 : ℚ) / 1152921504606846976, (-533081665444295 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg8Trace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
