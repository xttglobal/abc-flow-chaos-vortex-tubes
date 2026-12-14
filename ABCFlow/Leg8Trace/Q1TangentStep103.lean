/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState104
import ABCFlow.Leg8Data.Q1TangentState103
import ABCFlow.Leg8Trace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-162838094985825 : ℚ) / 1152921504606846976, (-129869328708275 : ℚ) / 1152921504606846976⟩, ⟨(-857123236087105 : ℚ) / 1152921504606846976, (-749481406794169 : ℚ) / 1152921504606846976⟩, ⟨(-925966408903399 : ℚ) / 1152921504606846976, (-407814913875171 : ℚ) / 576460752303423488⟩], ![⟨(-442358891008659 : ℚ) / 1152921504606846976, (-2512673725447 : ℚ) / 9007199254740992⟩, ⟨(-2920465018876315 : ℚ) / 1152921504606846976, (-1271304782624873 : ℚ) / 576460752303423488⟩, ⟨(-3053548745291493 : ℚ) / 1152921504606846976, (-1336374804203235 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg8Trace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
