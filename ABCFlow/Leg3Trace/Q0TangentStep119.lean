/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState120
import ABCFlow.Leg3Data.Q0TangentState119
import ABCFlow.Leg3Trace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(167160386426845 : ℚ) / 1152921504606846976, (198860271950373 : ℚ) / 1152921504606846976⟩, ⟨(12972452119325 : ℚ) / 1152921504606846976, (53843154422565 : ℚ) / 1152921504606846976⟩, ⟨(-72322818075823 : ℚ) / 288230376151711744, (-33112728380989 : ℚ) / 144115188075855872⟩], ![⟨(832427434954973 : ℚ) / 1152921504606846976, (497668566812129 : ℚ) / 576460752303423488⟩, ⟨(174756447539337 : ℚ) / 1152921504606846976, (188539395237691 : ℚ) / 576460752303423488⟩, ⟨(-679516663253997 : ℚ) / 576460752303423488, (-151289865215451 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg3Trace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
