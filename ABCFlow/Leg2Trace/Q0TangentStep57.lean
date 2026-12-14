/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState58
import ABCFlow.Leg2Data.Q0TangentState57
import ABCFlow.Leg2Trace.Q0Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(466209375259299 : ℚ) / 1152921504606846976, (521884739070891 : ℚ) / 1152921504606846976⟩, ⟨(-458642938039329 : ℚ) / 1152921504606846976, (-403177460402211 : ℚ) / 1152921504606846976⟩, ⟨(357875155040043 : ℚ) / 1152921504606846976, (402419482065143 : ℚ) / 1152921504606846976⟩], ![⟨(170595409778973 : ℚ) / 72057594037927936, (3068053370100715 : ℚ) / 1152921504606846976⟩, ⟨(-3131218610449289 : ℚ) / 1152921504606846976, (-1399576785572631 : ℚ) / 576460752303423488⟩, ⟨(2050404879550135 : ℚ) / 1152921504606846976, (2369132163959233 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg2Trace.Q0.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
