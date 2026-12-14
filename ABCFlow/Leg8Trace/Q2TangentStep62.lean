/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState63
import ABCFlow.Leg8Data.Q2TangentState62
import ABCFlow.Leg8Trace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(732849995180043 : ℚ) / 1152921504606846976, (373675713126047 : ℚ) / 576460752303423488⟩, ⟨(-702310074584423 : ℚ) / 1152921504606846976, (-340117833754649 : ℚ) / 576460752303423488⟩, ⟨(554543898698219 : ℚ) / 1152921504606846976, (570209381944131 : ℚ) / 1152921504606846976⟩], ![⟨(235561136089691 : ℚ) / 72057594037927936, (3849897165248033 : ℚ) / 1152921504606846976⟩, ⟨(-4032403354911939 : ℚ) / 1152921504606846976, (-3923885435218629 : ℚ) / 1152921504606846976⟩, ⟨(3085762779418163 : ℚ) / 1152921504606846976, (3177347889301917 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg8Trace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
