/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState54
import ABCFlow.Leg7Data.Q0TangentState53
import ABCFlow.Leg7Trace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(34695695775155 : ℚ) / 144115188075855872, (161870761796675 : ℚ) / 576460752303423488⟩, ⟨(-259452656440975 : ℚ) / 1152921504606846976, (-108991544124533 : ℚ) / 576460752303423488⟩, ⟨(51265281796865 : ℚ) / 288230376151711744, (241411501140387 : ℚ) / 1152921504606846976⟩], ![⟨(1453862850092499 : ℚ) / 1152921504606846976, (1706955281771901 : ℚ) / 1152921504606846976⟩, ⟨(-940155248705595 : ℚ) / 576460752303423488, (-833328773840189 : ℚ) / 576460752303423488⟩, ⟨(384745777492431 : ℚ) / 576460752303423488, (1012850014476421 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg7Trace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
