/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState15
import ABCFlow.Leg7Data.Q3TangentState14
import ABCFlow.Leg7Trace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(1006695224741 : ℚ) / 1152921504606846976, (610862901469 : ℚ) / 576460752303423488⟩, ⟨(-51404261747 : ℚ) / 72057594037927936, (-341203962605 : ℚ) / 576460752303423488⟩, ⟨(1619024593087 : ℚ) / 1152921504606846976, (1729946002189 : ℚ) / 1152921504606846976⟩], ![⟨(-82287067634573 : ℚ) / 576460752303423488, (-143205167830503 : ℚ) / 1152921504606846976⟩, ⟨(-379431887322725 : ℚ) / 1152921504606846976, (-175693363821207 : ℚ) / 576460752303423488⟩, ⟨(-354387620107893 : ℚ) / 1152921504606846976, (-81488728484385 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg7Trace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
