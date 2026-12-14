/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState120
import ABCFlow.Leg8Data.Q1TangentState119
import ABCFlow.Leg8Trace.Q1Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(101669996084335 : ℚ) / 576460752303423488, (242837822859427 : ℚ) / 1152921504606846976⟩, ⟨(16645434391467 : ℚ) / 1152921504606846976, (33513097216105 : ℚ) / 576460752303423488⟩, ⟨(-351785847664995 : ℚ) / 1152921504606846976, (-80210727095887 : ℚ) / 288230376151711744⟩], ![⟨(424670144799085 : ℚ) / 576460752303423488, (1020245344253513 : ℚ) / 1152921504606846976⟩, ⟨(181298940922385 : ℚ) / 1152921504606846976, (391127441752983 : ℚ) / 1152921504606846976⟩, ⟨(-346773292375313 : ℚ) / 288230376151711744, (-19210101063017 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg8Trace.Q1.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
