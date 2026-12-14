/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState85
import ABCFlow.Leg3Data.Q1TangentState84
import ABCFlow.Leg3Trace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(61584380217603 : ℚ) / 1152921504606846976, (76469510468385 : ℚ) / 1152921504606846976⟩, ⟨(-163889256966707 : ℚ) / 576460752303423488, (-290764394142285 : ℚ) / 1152921504606846976⟩, ⟨(-371811561142477 : ℚ) / 1152921504606846976, (-330784268488915 : ℚ) / 1152921504606846976⟩], ![⟨(1357881622921 : ℚ) / 9007199254740992, (120667460683703 : ℚ) / 576460752303423488⟩, ⟨(-358257275126017 : ℚ) / 288230376151711744, (-1288757000360875 : ℚ) / 1152921504606846976⟩, ⟨(-1347311505000983 : ℚ) / 1152921504606846976, (-582615094889347 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg3Trace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
