/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState57
import ABCFlow.Leg3Data.Q0TangentState56
import ABCFlow.Leg3Trace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(96356493302003 : ℚ) / 288230376151711744, (437701555781777 : ℚ) / 1152921504606846976⟩, ⟨(-378124140782777 : ℚ) / 1152921504606846976, (-163572041209425 : ℚ) / 576460752303423488⟩, ⟨(294782827174999 : ℚ) / 1152921504606846976, (336665088378329 : ℚ) / 1152921504606846976⟩], ![⟨(2373844163951275 : ℚ) / 1152921504606846976, (677021412649141 : ℚ) / 288230376151711744⟩, ⟨(-1387844059490029 : ℚ) / 576460752303423488, (-2455404574671619 : ℚ) / 1152921504606846976⟩, ⟨(429335260184063 : ℚ) / 288230376151711744, (2032472292062045 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg3Trace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
