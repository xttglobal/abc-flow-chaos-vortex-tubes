/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState16
import ABCFlow.Leg7Data.Q0TangentState15
import ABCFlow.Leg7Trace.Q0Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1221890550065 : ℚ) / 1152921504606846976, (1444761020391 : ℚ) / 1152921504606846976⟩, ⟨(-43734651333 : ℚ) / 72057594037927936, (-144082526787 : ℚ) / 288230376151711744⟩, ⟨(54075665377 : ℚ) / 36028797018963968, (1863316814327 : ℚ) / 1152921504606846976⟩], ![⟨(-145210805845707 : ℚ) / 1152921504606846976, (-31436530317819 : ℚ) / 288230376151711744⟩, ⟨(-407714047062079 : ℚ) / 1152921504606846976, (-379317372756047 : ℚ) / 1152921504606846976⟩, ⟨(-47814783637917 : ℚ) / 144115188075855872, (-354110789495349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg7Trace.Q0.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
