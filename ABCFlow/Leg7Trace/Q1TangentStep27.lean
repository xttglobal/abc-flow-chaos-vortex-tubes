/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState28
import ABCFlow.Leg7Data.Q1TangentState27
import ABCFlow.Leg7Trace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5955847225579 : ℚ) / 1152921504606846976, (6772121472409 : ℚ) / 1152921504606846976⟩, ⟨(-1521107682957 : ℚ) / 1152921504606846976, (-1184939779217 : ℚ) / 1152921504606846976⟩, ⟨(5166513213335 : ℚ) / 1152921504606846976, (178748096115 : ℚ) / 36028797018963968⟩], ![⟨(-6186455852697 : ℚ) / 576460752303423488, (-1189714546623 : ℚ) / 288230376151711744⟩, ⟨(-94274583413613 : ℚ) / 144115188075855872, (-363690419888807 : ℚ) / 576460752303423488⟩, ⟨(-176425010383125 : ℚ) / 288230376151711744, (-682392070441165 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg7Trace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
