/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState64
import ABCFlow.Leg8Data.Q0TangentState63
import ABCFlow.Leg8Trace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(87900538150109 : ℚ) / 144115188075855872, (735628385420525 : ℚ) / 1152921504606846976⟩, ⟨(-345414986327101 : ℚ) / 576460752303423488, (-666450580116805 : ℚ) / 1152921504606846976⟩, ⟨(520225975323725 : ℚ) / 1152921504606846976, (277760364614193 : ℚ) / 576460752303423488⟩], ![⟨(1784547371870141 : ℚ) / 576460752303423488, (3764088675987809 : ℚ) / 1152921504606846976⟩, ⟨(-3950386424111417 : ℚ) / 1152921504606846976, (-1894007691395123 : ℚ) / 576460752303423488⟩, ⟨(2949271909612937 : ℚ) / 1152921504606846976, (3104524513780683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg8Trace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
