/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState17
import ABCFlow.Leg2Data.Q1TangentState16
import ABCFlow.Leg2Trace.Q1Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1340486169403 : ℚ) / 1152921504606846976, (1559162604543 : ℚ) / 1152921504606846976⟩, ⟨(-3992666441 : ℚ) / 9007199254740992, (-412699328755 : ℚ) / 1152921504606846976⟩, ⟨(1751668887615 : ℚ) / 1152921504606846976, (1899396773293 : ℚ) / 1152921504606846976⟩], ![⟨(-64286090416837 : ℚ) / 576460752303423488, (-110777250636929 : ℚ) / 1152921504606846976⟩, ⟨(-431283233904333 : ℚ) / 1152921504606846976, (-202098284515437 : ℚ) / 576460752303423488⟩, ⟨(-199052903859431 : ℚ) / 576460752303423488, (-370614528166577 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg2Trace.Q1.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
