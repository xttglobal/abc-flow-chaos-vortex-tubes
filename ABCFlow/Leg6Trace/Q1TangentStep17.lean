/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState18
import ABCFlow.Leg6Data.Q1TangentState17
import ABCFlow.Leg6Trace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(-282232426611 : ℚ) / 18014398509481984, (-8948478223391 : ℚ) / 576460752303423488⟩, ⟨(-22080820179503 : ℚ) / 1152921504606846976, (-323460064195 : ℚ) / 18014398509481984⟩, ⟨(-102969748107 : ℚ) / 72057594037927936, (-213301770671 : ℚ) / 288230376151711744⟩], ![⟨(-148178084373859 : ℚ) / 1152921504606846976, (-130795214919641 : ℚ) / 1152921504606846976⟩, ⟨(70193457373683 : ℚ) / 288230376151711744, (318512198282989 : ℚ) / 1152921504606846976⟩, ⟨(378984465956157 : ℚ) / 1152921504606846976, (430962879211439 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg6Trace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
