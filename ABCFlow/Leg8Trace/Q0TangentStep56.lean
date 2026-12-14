/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState57
import ABCFlow.Leg8Data.Q0TangentState56
import ABCFlow.Leg8Trace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(117421712181659 : ℚ) / 288230376151711744, (533370062521977 : ℚ) / 1152921504606846976⟩, ⟨(-28769427690571 : ℚ) / 72057594037927936, (-398228457980691 : ℚ) / 1152921504606846976⟩, ⟨(358453172747191 : ℚ) / 1152921504606846976, (409367105361081 : ℚ) / 1152921504606846976⟩], ![⟨(2404759133550791 : ℚ) / 1152921504606846976, (685778333787971 : ℚ) / 288230376151711744⟩, ⟨(-702646283924175 : ℚ) / 288230376151711744, (-310799232841969 : ℚ) / 144115188075855872⟩, ⟨(1734735302135303 : ℚ) / 1152921504606846976, (1026665047138861 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg8Trace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
