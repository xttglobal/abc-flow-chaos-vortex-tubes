/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState92
import ABCFlow.N0ReturnData.Q0TangentState91
import ABCFlow.N0ReturnTrace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-127800691253535 : ℚ) / 1152921504606846976, (-11458285070907 : ℚ) / 144115188075855872⟩, ⟨(-906063470544149 : ℚ) / 1152921504606846976, (-201974340960559 : ℚ) / 288230376151711744⟩, ⟨(-470166314832323 : ℚ) / 576460752303423488, (-422779051970905 : ℚ) / 576460752303423488⟩], ![⟨(-493362367818115 : ℚ) / 1152921504606846976, (-375384736824077 : ℚ) / 1152921504606846976⟩, ⟨(-820258987567559 : ℚ) / 288230376151711744, (-2920888307544137 : ℚ) / 1152921504606846976⟩, ⟨(-808360035119765 : ℚ) / 288230376151711744, (-2875050292239883 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.N0ReturnTrace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
