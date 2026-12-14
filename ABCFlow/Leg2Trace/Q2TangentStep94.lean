/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState95
import ABCFlow.Leg2Data.Q2TangentState94
import ABCFlow.Leg2Trace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-51947087725925 : ℚ) / 288230376151711744, (-22078170366355 : ℚ) / 144115188075855872⟩, ⟨(-1082463365004813 : ℚ) / 1152921504606846976, (-498928965844771 : ℚ) / 576460752303423488⟩, ⟨(-1115697319076473 : ℚ) / 1152921504606846976, (-1030417751088669 : ℚ) / 1152921504606846976⟩], ![⟨(-396521539544315 : ℚ) / 576460752303423488, (-171158782728695 : ℚ) / 288230376151711744⟩, ⟨(-4204768559556633 : ℚ) / 1152921504606846976, (-1931366905120635 : ℚ) / 576460752303423488⟩, ⟨(-1047051306649087 : ℚ) / 288230376151711744, (-3834799955344715 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg2Trace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
