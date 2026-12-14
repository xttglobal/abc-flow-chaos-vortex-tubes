/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState76
import ABCFlow.Leg8Data.Q0TangentState75
import ABCFlow.Leg8Trace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(201925025743689 : ℚ) / 1152921504606846976, (225826828286745 : ℚ) / 1152921504606846976⟩, ⟨(-242122019805909 : ℚ) / 1152921504606846976, (-226420524449517 : ℚ) / 1152921504606846976⟩, ⟨(-104933572444461 : ℚ) / 1152921504606846976, (-8044971650685 : ℚ) / 144115188075855872⟩], ![⟨(191370807689889 : ℚ) / 288230376151711744, (56445592719217 : ℚ) / 72057594037927936⟩, ⟨(-603820891509585 : ℚ) / 576460752303423488, (-136030447092243 : ℚ) / 144115188075855872⟩, ⟨(-29810087542145 : ℚ) / 1152921504606846976, (153787435693319 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg8Trace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
