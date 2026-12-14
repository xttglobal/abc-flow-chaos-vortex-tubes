/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState27
import ABCFlow.Leg8Data.Q0TangentState26
import ABCFlow.Leg8Trace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5637910848135 : ℚ) / 1152921504606846976, (1603056889707 : ℚ) / 288230376151711744⟩, ⟨(-163859456401 : ℚ) / 144115188075855872, (-1008053784235 : ℚ) / 1152921504606846976⟩, ⟨(2516016762573 : ℚ) / 576460752303423488, (5566111514863 : ℚ) / 1152921504606846976⟩], ![⟨(-19449477187205 : ℚ) / 1152921504606846976, (-11600702470121 : ℚ) / 1152921504606846976⟩, ⟨(-173978063892915 : ℚ) / 288230376151711744, (-671514412950009 : ℚ) / 1152921504606846976⟩, ⟨(-80932467094851 : ℚ) / 144115188075855872, (-625963497489391 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg8Trace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
