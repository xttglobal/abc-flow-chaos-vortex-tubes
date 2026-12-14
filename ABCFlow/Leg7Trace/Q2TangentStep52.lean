/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState53
import ABCFlow.Leg7Data.Q2TangentState52
import ABCFlow.Leg7Trace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(237295219148089 : ℚ) / 1152921504606846976, (277488425481251 : ℚ) / 1152921504606846976⟩, ⟨(-217867190415685 : ℚ) / 1152921504606846976, (-182447649325135 : ℚ) / 1152921504606846976⟩, ⟨(10849587458615 : ℚ) / 72057594037927936, (51249959482071 : ℚ) / 288230376151711744⟩], ![⟨(1244602942213899 : ℚ) / 1152921504606846976, (366420821758643 : ℚ) / 288230376151711744⟩, ⟨(-1677043418190141 : ℚ) / 1152921504606846976, (-1497954718564943 : ℚ) / 1152921504606846976⟩, ⟨(560664315762363 : ℚ) / 1152921504606846976, (193999342739493 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg7Trace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
