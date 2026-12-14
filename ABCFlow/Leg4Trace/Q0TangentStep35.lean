/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState36
import ABCFlow.Leg4Data.Q0TangentState35
import ABCFlow.Leg4Trace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(7374890912557 : ℚ) / 576460752303423488, (17064693260273 : ℚ) / 1152921504606846976⟩, ⟨(-3985937080187 : ℚ) / 576460752303423488, (-3245275777115 : ℚ) / 576460752303423488⟩, ⟨(10578178583449 : ℚ) / 1152921504606846976, (12061583302979 : ℚ) / 1152921504606846976⟩], ![⟨(51987990552887 : ℚ) / 1152921504606846976, (65518001357929 : ℚ) / 1152921504606846976⟩, ⟨(-196509111181833 : ℚ) / 288230376151711744, (-781912989043375 : ℚ) / 1152921504606846976⟩, ⟨(-170594690874557 : ℚ) / 288230376151711744, (-166897252808685 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg4Trace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
