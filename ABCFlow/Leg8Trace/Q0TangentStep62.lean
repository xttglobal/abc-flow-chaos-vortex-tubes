/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState63
import ABCFlow.Leg8Data.Q0TangentState62
import ABCFlow.Leg8Trace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(365761636160117 : ℚ) / 576460752303423488, (46600924314515 : ℚ) / 72057594037927936⟩, ⟨(-700788070821629 : ℚ) / 1152921504606846976, (-339569949424947 : ℚ) / 576460752303423488⟩, ⟨(553088614671791 : ℚ) / 1152921504606846976, (569068669275463 : ℚ) / 1152921504606846976⟩], ![⟨(1870269744474605 : ℚ) / 576460752303423488, (3823125771663957 : ℚ) / 1152921504606846976⟩, ⟨(-4005066534908993 : ℚ) / 1152921504606846976, (-3899458450749865 : ℚ) / 1152921504606846976⟩, ⟨(1532919266859009 : ℚ) / 576460752303423488, (3155104690931347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg8Trace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
