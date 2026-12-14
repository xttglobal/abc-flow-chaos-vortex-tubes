/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState38
import ABCFlow.Leg3Data.Q0TangentState37
import ABCFlow.Leg3Trace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(5244153803723 : ℚ) / 288230376151711744, (24347866581569 : ℚ) / 1152921504606846976⟩, ⟨(-12614151017189 : ℚ) / 1152921504606846976, (-1292645037929 : ℚ) / 144115188075855872⟩, ⟨(14636972866675 : ℚ) / 1152921504606846976, (16834862085985 : ℚ) / 1152921504606846976⟩], ![⟨(25360417347647 : ℚ) / 288230376151711744, (61478952486113 : ℚ) / 576460752303423488⟩, ⟨(-199995720248547 : ℚ) / 288230376151711744, (-796849760994833 : ℚ) / 1152921504606846976⟩, ⟨(-317111410726089 : ℚ) / 576460752303423488, (-303514672883285 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg3Trace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
