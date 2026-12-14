/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState73
import ABCFlow.Leg7Data.Q2TangentState72
import ABCFlow.Leg7Trace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(321645628446223 : ℚ) / 1152921504606846976, (92453069879161 : ℚ) / 288230376151711744⟩, ⟨(-181198807514547 : ℚ) / 576460752303423488, (-158763346064947 : ℚ) / 576460752303423488⟩, ⟨(66162073550955 : ℚ) / 1152921504606846976, (126144464420715 : ℚ) / 1152921504606846976⟩], ![⟨(370545519166983 : ℚ) / 288230376151711744, (441874780502813 : ℚ) / 288230376151711744⟩, ⟨(-2060274780673893 : ℚ) / 1152921504606846976, (-1773887257695749 : ℚ) / 1152921504606846976⟩, ⟨(807086901061415 : ℚ) / 1152921504606846976, (556919942354699 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg7Trace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
