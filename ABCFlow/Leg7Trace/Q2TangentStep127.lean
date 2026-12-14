/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState128
import ABCFlow.Leg7Data.Q2TangentState127
import ABCFlow.Leg7Trace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(608342490333405 : ℚ) / 1152921504606846976, (692690446626963 : ℚ) / 1152921504606846976⟩, ⟨(457815937983409 : ℚ) / 1152921504606846976, (537507615598831 : ℚ) / 1152921504606846976⟩, ⟨(-776626473686765 : ℚ) / 1152921504606846976, (-173270580713841 : ℚ) / 288230376151711744⟩], ![⟨(2600676267165391 : ℚ) / 1152921504606846976, (3006569980209517 : ℚ) / 1152921504606846976⟩, ⟨(2060614330827099 : ℚ) / 1152921504606846976, (2439092034150525 : ℚ) / 1152921504606846976⟩, ⟨(-3381757566852109 : ℚ) / 1152921504606846976, (-741132190055377 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg7Trace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
