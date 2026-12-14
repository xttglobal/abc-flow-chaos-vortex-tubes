/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState103
import ABCFlow.Leg3Data.Q0TangentState102
import ABCFlow.Leg3Trace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-159727082482989 : ℚ) / 1152921504606846976, (-133014969076401 : ℚ) / 1152921504606846976⟩, ⟨(-791880420252265 : ℚ) / 1152921504606846976, (-351445367853407 : ℚ) / 576460752303423488⟩, ⟨(-850583755887705 : ℚ) / 1152921504606846976, (-379794232148661 : ℚ) / 576460752303423488⟩], ![⟨(-544247538714941 : ℚ) / 1152921504606846976, (-426279284556721 : ℚ) / 1152921504606846976⟩, ⟨(-3214775510040347 : ℚ) / 1152921504606846976, (-2840574560238121 : ℚ) / 1152921504606846976⟩, ⟨(-3347403853168579 : ℚ) / 1152921504606846976, (-2970988773686859 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg3Trace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
