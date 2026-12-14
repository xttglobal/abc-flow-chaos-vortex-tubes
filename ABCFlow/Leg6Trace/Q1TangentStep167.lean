/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState168
import ABCFlow.Leg6Data.Q1TangentState167
import ABCFlow.Leg6Trace.Q1Step167

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step167 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step167
  inputBox := box167
  outputBox := box168
  tubeBox := ![![⟨(62280277383475 : ℚ) / 1152921504606846976, (13257771618059 : ℚ) / 144115188075855872⟩, ⟨(185054330846295 : ℚ) / 288230376151711744, (867901619704519 : ℚ) / 1152921504606846976⟩, ⟨(203281035541743 : ℚ) / 288230376151711744, (947349431048853 : ℚ) / 1152921504606846976⟩], ![⟨(-40351428436857 : ℚ) / 1152921504606846976, (20513644167065 : ℚ) / 288230376151711744⟩, ⟨(-2241010476399675 : ℚ) / 1152921504606846976, (-118039342250395 : ℚ) / 72057594037927936⟩, ⟨(-2246482261509591 : ℚ) / 1152921504606846976, (-1890991311915627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step167_accepted : step167.check = true := by
  apply step167.check_of_parts ABCFlow.Leg6Trace.Q1.step167_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
