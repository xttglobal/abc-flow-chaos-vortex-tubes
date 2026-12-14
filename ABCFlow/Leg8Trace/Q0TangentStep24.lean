/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState25
import ABCFlow.Leg8Data.Q0TangentState24
import ABCFlow.Leg8Trace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(4379887197257 : ℚ) / 1152921504606846976, (4967314937641 : ℚ) / 1152921504606846976⟩, ⟨(-776560455595 : ℚ) / 1152921504606846976, (-37701746809 : ℚ) / 72057594037927936⟩, ⟨(4132102890217 : ℚ) / 1152921504606846976, (4558091140469 : ℚ) / 1152921504606846976⟩], ![⟨(-8839068281579 : ℚ) / 288230376151711744, (-26890572782399 : ℚ) / 1152921504606846976⟩, ⟨(-649134896437287 : ℚ) / 1152921504606846976, (-622543285078385 : ℚ) / 1152921504606846976⟩, ⟨(-151737854109997 : ℚ) / 288230376151711744, (-72795575662545 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg8Trace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
