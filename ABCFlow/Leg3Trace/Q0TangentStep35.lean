/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState36
import ABCFlow.Leg3Data.Q0TangentState35
import ABCFlow.Leg3Trace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(7830668249933 : ℚ) / 576460752303423488, (4529497944803 : ℚ) / 288230376151711744⟩, ⟨(-4231524814571 : ℚ) / 576460752303423488, (-6888270834373 : ℚ) / 1152921504606846976⟩, ⟨(11226421242849 : ℚ) / 1152921504606846976, (12795718008329 : ℚ) / 1152921504606846976⟩], ![⟨(33701311911771 : ℚ) / 576460752303423488, (20880746888477 : ℚ) / 288230376151711744⟩, ⟨(-796318994322771 : ℚ) / 1152921504606846976, (-6176724991923 : ℚ) / 9007199254740992⟩, ⟨(-335794386818441 : ℚ) / 576460752303423488, (-655028360835845 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg3Trace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
