/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState129
import ABCFlow.Leg7Data.Q1TangentState128
import ABCFlow.Leg7Trace.Q1Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(675828548070505 : ℚ) / 1152921504606846976, (43576500870511 : ℚ) / 72057594037927936⟩, ⟨(523366142102881 : ℚ) / 1152921504606846976, (541859545819163 : ℚ) / 1152921504606846976⟩, ⟨(-195174238504603 : ℚ) / 288230376151711744, (-757869871698015 : ℚ) / 1152921504606846976⟩], ![⟨(720111978068719 : ℚ) / 288230376151711744, (3015183449743957 : ℚ) / 1152921504606846976⟩, ⟨(2334742022421807 : ℚ) / 1152921504606846976, (306167539414891 : ℚ) / 144115188075855872⟩, ⟨(-211735954531503 : ℚ) / 72057594037927936, (-3242098515484733 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg7Trace.Q1.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
