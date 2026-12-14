/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState39
import ABCFlow.Leg2Data.Q3TangentState38
import ABCFlow.Leg2Trace.Q3Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(26104978062805 : ℚ) / 1152921504606846976, (7586406596037 : ℚ) / 288230376151711744⟩, ⟨(-128387921557 : ℚ) / 9007199254740992, (-13509788514689 : ℚ) / 1152921504606846976⟩, ⟨(4511228466937 : ℚ) / 288230376151711744, (20843417241465 : ℚ) / 1152921504606846976⟩], ![⟨(63058938112893 : ℚ) / 576460752303423488, (75873856690261 : ℚ) / 576460752303423488⟩, ⟨(-806197665208683 : ℚ) / 1152921504606846976, (-401396636349703 : ℚ) / 576460752303423488⟩, ⟨(-606946385582515 : ℚ) / 1152921504606846976, (-573704211174211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg2Trace.Q3.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
