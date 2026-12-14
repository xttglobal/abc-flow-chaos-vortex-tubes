/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState150
import ABCFlow.Leg6Data.Q0TangentState149
import ABCFlow.Leg6Trace.Q0Step149

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step149 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step149
  inputBox := box149
  outputBox := box150
  tubeBox := ![![⟨(4874796511061 : ℚ) / 1152921504606846976, (53809382005663 : ℚ) / 1152921504606846976⟩, ⟨(937776343817495 : ℚ) / 1152921504606846976, (537296655106439 : ℚ) / 576460752303423488⟩, ⟨(256570725390053 : ℚ) / 288230376151711744, (9035735247953 : ℚ) / 9007199254740992⟩], ![⟨(-288828351932621 : ℚ) / 1152921504606846976, (-175831033740033 : ℚ) / 1152921504606846976⟩, ⟨(-697528604756853 : ℚ) / 288230376151711744, (-2424231982476997 : ℚ) / 1152921504606846976⟩, ⟨(-653168820335065 : ℚ) / 288230376151711744, (-2242403143063595 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step149_accepted : step149.check = true := by
  apply step149.check_of_parts ABCFlow.Leg6Trace.Q0.step149_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
