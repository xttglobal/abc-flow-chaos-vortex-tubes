/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState11
import ABCFlow.Leg7Data.Q2TangentState10
import ABCFlow.Leg7Trace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(173812861057 : ℚ) / 1152921504606846976, (95233748149 : ℚ) / 288230376151711744⟩, ⟨(-1443612542213 : ℚ) / 1152921504606846976, (-1270006292731 : ℚ) / 1152921504606846976⟩, ⟨(1358730646801 : ℚ) / 1152921504606846976, (1403299152925 : ℚ) / 1152921504606846976⟩], ![⟨(-258419691437047 : ℚ) / 1152921504606846976, (-232426243218035 : ℚ) / 1152921504606846976⟩, ⟨(-268086675440787 : ℚ) / 1152921504606846976, (-59188184750927 : ℚ) / 288230376151711744⟩, ⟨(-240431053062079 : ℚ) / 1152921504606846976, (-211402990616101 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg7Trace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
