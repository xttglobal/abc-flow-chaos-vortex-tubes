/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState73
import ABCFlow.Leg8Data.Q2TangentState72
import ABCFlow.Leg8Trace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(271309524895035 : ℚ) / 1152921504606846976, (155191852424503 : ℚ) / 576460752303423488⟩, ⟨(-76685082498207 : ℚ) / 288230376151711744, (-135743176721751 : ℚ) / 576460752303423488⟩, ⟨(15008332487325 : ℚ) / 1152921504606846976, (66849579435373 : ℚ) / 1152921504606846976⟩], ![⟨(1163963351311397 : ℚ) / 1152921504606846976, (346860692305541 : ℚ) / 288230376151711744⟩, ⟨(-1654476304970831 : ℚ) / 1152921504606846976, (-1432411781176365 : ℚ) / 1152921504606846976⟩, ⟨(256776058541473 : ℚ) / 576460752303423488, (47820343570319 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg8Trace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
