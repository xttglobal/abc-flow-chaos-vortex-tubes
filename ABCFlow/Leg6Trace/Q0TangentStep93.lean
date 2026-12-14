/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState94
import ABCFlow.Leg6Data.Q0TangentState93
import ABCFlow.Leg6Trace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-22832761075813 : ℚ) / 1152921504606846976, (-20428798232315 : ℚ) / 1152921504606846976⟩, ⟨(-29229727019005 : ℚ) / 576460752303423488, (-28398349831823 : ℚ) / 576460752303423488⟩, ⟨(-38796544977081 : ℚ) / 576460752303423488, (-18802437865573 : ℚ) / 288230376151711744⟩], ![⟨(50681624560661 : ℚ) / 1152921504606846976, (32234284843177 : ℚ) / 576460752303423488⟩, ⟨(-1058760711573573 : ℚ) / 1152921504606846976, (-1043484814448123 : ℚ) / 1152921504606846976⟩, ⟨(-474891802291491 : ℚ) / 576460752303423488, (-939960111998607 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg6Trace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
