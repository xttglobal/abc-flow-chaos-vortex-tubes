/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState9
import ABCFlow.Leg2Data.Q0TangentState8
import ABCFlow.Leg2Trace.Q0Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-46542448693 : ℚ) / 288230376151711744, (-11764682955 : ℚ) / 1152921504606846976⟩, ⟨(-200710720369 : ℚ) / 144115188075855872, (-364116594095 : ℚ) / 288230376151711744⟩, ⟨(1176359038293 : ℚ) / 1152921504606846976, (1234428725105 : ℚ) / 1152921504606846976⟩], ![⟨(-38930826153753 : ℚ) / 144115188075855872, (-286301163621185 : ℚ) / 1152921504606846976⟩, ⟨(-211964386249611 : ℚ) / 1152921504606846976, (-10952587570997 : ℚ) / 72057594037927936⟩, ⟨(-174197907535069 : ℚ) / 1152921504606846976, (-36507052865709 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg2Trace.Q0.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
