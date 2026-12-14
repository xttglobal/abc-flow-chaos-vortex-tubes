/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState77
import ABCFlow.Leg7Data.Q1TangentState76
import ABCFlow.Leg7Trace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(214088791524395 : ℚ) / 1152921504606846976, (239702338544605 : ℚ) / 1152921504606846976⟩, ⟨(-257675317793575 : ℚ) / 1152921504606846976, (-240781206266503 : ℚ) / 1152921504606846976⟩, ⟨(-27528731501165 : ℚ) / 288230376151711744, (-66907183205519 : ℚ) / 1152921504606846976⟩], ![⟨(847093267476303 : ℚ) / 1152921504606846976, (250218637168393 : ℚ) / 288230376151711744⟩, ⟨(-41878359192565 : ℚ) / 36028797018963968, (-301775786440257 : ℚ) / 288230376151711744⟩, ⟨(-35309879013019 : ℚ) / 1152921504606846976, (21074277390875 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg7Trace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
