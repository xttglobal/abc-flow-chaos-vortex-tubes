/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState85
import ABCFlow.Leg7Data.Q1TangentState84
import ABCFlow.Leg7Trace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(24127357156449 : ℚ) / 288230376151711744, (28485090735143 : ℚ) / 288230376151711744⟩, ⟨(-378898513940755 : ℚ) / 1152921504606846976, (-42333623515675 : ℚ) / 144115188075855872⟩, ⟨(-429851094873043 : ℚ) / 1152921504606846976, (-190657280386379 : ℚ) / 576460752303423488⟩], ![⟨(32073130322123 : ℚ) / 144115188075855872, (330084404708723 : ℚ) / 1152921504606846976⟩, ⟨(-1472164769789079 : ℚ) / 1152921504606846976, (-167157441802555 : ℚ) / 144115188075855872⟩, ⟨(-1332569719302871 : ℚ) / 1152921504606846976, (-1141311130865671 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg7Trace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
