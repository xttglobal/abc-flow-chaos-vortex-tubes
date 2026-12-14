/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState93
import ABCFlow.Leg7Data.Q0TangentState92
import ABCFlow.Leg7Trace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-8837822800339 : ℚ) / 72057594037927936, (-100387947062137 : ℚ) / 1152921504606846976⟩, ⟨(-1021101982053689 : ℚ) / 1152921504606846976, (-227313805326239 : ℚ) / 288230376151711744⟩, ⟨(-1059605241752425 : ℚ) / 1152921504606846976, (-475870058164937 : ℚ) / 576460752303423488⟩], ![⟨(-542748378625771 : ℚ) / 1152921504606846976, (-410458645984255 : ℚ) / 1152921504606846976⟩, ⟨(-3642471617283983 : ℚ) / 1152921504606846976, (-1617616298196443 : ℚ) / 576460752303423488⟩, ⟨(-3584376524146521 : ℚ) / 1152921504606846976, (-794910597260649 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg7Trace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
