/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState43
import ABCFlow.Leg8Data.Q1TangentState42
import ABCFlow.Leg8Trace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(27277350579851 : ℚ) / 576460752303423488, (63740007731127 : ℚ) / 1152921504606846976⟩, ⟨(-39901480276169 : ℚ) / 1152921504606846976, (-33041970119035 : ℚ) / 1152921504606846976⟩, ⟨(37303010640725 : ℚ) / 1152921504606846976, (2733012290919 : ℚ) / 72057594037927936⟩], ![⟨(63250750303875 : ℚ) / 288230376151711744, (300871671686113 : ℚ) / 1152921504606846976⟩, ⟨(-844328364346559 : ℚ) / 1152921504606846976, (-829337991511269 : ℚ) / 1152921504606846976⟩, ⟨(-223347222509537 : ℚ) / 576460752303423488, (-193345340327989 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg8Trace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
