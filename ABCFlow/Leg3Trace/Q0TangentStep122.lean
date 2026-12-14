/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState123
import ABCFlow.Leg3Data.Q0TangentState122
import ABCFlow.Leg3Trace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(265576470135875 : ℚ) / 1152921504606846976, (157592628910305 : ℚ) / 576460752303423488⟩, ⟨(136296010955605 : ℚ) / 1152921504606846976, (47792679424761 : ℚ) / 288230376151711744⟩, ⟨(-391554298423235 : ℚ) / 1152921504606846976, (-343922308794295 : ℚ) / 1152921504606846976⟩], ![⟨(1303024472683167 : ℚ) / 1152921504606846976, (1561632538604473 : ℚ) / 1152921504606846976⟩, ⟨(191930269596411 : ℚ) / 288230376151711744, (261786961954023 : ℚ) / 288230376151711744⟩, ⟨(-1905660021871919 : ℚ) / 1152921504606846976, (-1637269201114209 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg3Trace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
