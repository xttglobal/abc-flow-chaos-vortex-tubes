/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState95
import ABCFlow.Leg8Data.Q1TangentState94
import ABCFlow.Leg8Trace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-237332526439217 : ℚ) / 1152921504606846976, (-201056396237731 : ℚ) / 1152921504606846976⟩, ⟨(-1241883720742689 : ℚ) / 1152921504606846976, (-285788842082679 : ℚ) / 288230376151711744⟩, ⟨(-1279781770517031 : ℚ) / 1152921504606846976, (-1180480643588729 : ℚ) / 1152921504606846976⟩], ![⟨(-793420071380741 : ℚ) / 1152921504606846976, (-682850382612435 : ℚ) / 1152921504606846976⟩, ⟨(-4218516815257019 : ℚ) / 1152921504606846976, (-3869266375812317 : ℚ) / 1152921504606846976⟩, ⟨(-2099520011391395 : ℚ) / 576460752303423488, (-3838937702279713 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg8Trace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
