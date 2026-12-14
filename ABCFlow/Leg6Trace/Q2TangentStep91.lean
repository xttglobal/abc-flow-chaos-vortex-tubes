/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState92
import ABCFlow.Leg6Data.Q2TangentState91
import ABCFlow.Leg6Trace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-18558316666327 : ℚ) / 1152921504606846976, (-17018075937147 : ℚ) / 1152921504606846976⟩, ⟨(-60263624881077 : ℚ) / 1152921504606846976, (-29762375656603 : ℚ) / 576460752303423488⟩, ⟨(-18287917980091 : ℚ) / 288230376151711744, (-70418761055761 : ℚ) / 1152921504606846976⟩], ![⟨(26956664101879 : ℚ) / 1152921504606846976, (19503492641161 : ℚ) / 576460752303423488⟩, ⟨(-259052541241051 : ℚ) / 288230376151711744, (-1016311984091569 : ℚ) / 1152921504606846976⟩, ⟨(-940793255336679 : ℚ) / 1152921504606846976, (-919405635431115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg6Trace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
