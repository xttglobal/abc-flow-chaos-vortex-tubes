/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState35
import ABCFlow.Leg6Data.Q2TangentState34
import ABCFlow.Leg6Trace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(12771772166875 : ℚ) / 1152921504606846976, (1816127618609 : ℚ) / 144115188075855872⟩, ⟨(-37605222276599 : ℚ) / 1152921504606846976, (-35268133365657 : ℚ) / 1152921504606846976⟩, ⟨(-12554732460883 : ℚ) / 1152921504606846976, (-9645709370927 : ℚ) / 1152921504606846976⟩], ![⟨(-55171856188053 : ℚ) / 576460752303423488, (-59547910409347 : ℚ) / 1152921504606846976⟩, ⟨(206743071726597 : ℚ) / 288230376151711744, (928789702784343 : ℚ) / 1152921504606846976⟩, ⟨(1082373459526123 : ℚ) / 1152921504606846976, (1171949417182399 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg6Trace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
