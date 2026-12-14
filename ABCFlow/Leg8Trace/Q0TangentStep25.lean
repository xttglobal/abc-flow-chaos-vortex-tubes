/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState26
import ABCFlow.Leg8Data.Q0TangentState25
import ABCFlow.Leg8Trace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4966087644539 : ℚ) / 1152921504606846976, (2819704607249 : ℚ) / 576460752303423488⟩, ⟨(-1008825190981 : ℚ) / 1152921504606846976, (-776017971419 : ℚ) / 1152921504606846976⟩, ⟨(4557090790009 : ℚ) / 1152921504606846976, (5033188912195 : ℚ) / 1152921504606846976⟩], ![⟨(-13641647234483 : ℚ) / 576460752303423488, (-9603043504593 : ℚ) / 576460752303423488⟩, ⟨(-673291050118203 : ℚ) / 1152921504606846976, (-40478810610017 : ℚ) / 72057594037927936⟩, ⟨(-314131873426855 : ℚ) / 576460752303423488, (-75630639493265 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg8Trace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
