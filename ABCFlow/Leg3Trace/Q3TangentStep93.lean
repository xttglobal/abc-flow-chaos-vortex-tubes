/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState94
import ABCFlow.Leg3Data.Q3TangentState93
import ABCFlow.Leg3Trace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-83407486428133 : ℚ) / 576460752303423488, (-2108808302981 : ℚ) / 18014398509481984⟩, ⟨(-951149257663459 : ℚ) / 1152921504606846976, (-863479420451065 : ℚ) / 1152921504606846976⟩, ⟨(-489741472357643 : ℚ) / 576460752303423488, (-893566681441663 : ℚ) / 1152921504606846976⟩], ![⟨(-690783715634015 : ℚ) / 1152921504606846976, (-285935940758745 : ℚ) / 576460752303423488⟩, ⟨(-977608599376181 : ℚ) / 288230376151711744, (-3539631924908317 : ℚ) / 1152921504606846976⟩, ⟨(-484247342751007 : ℚ) / 144115188075855872, (-3500732912048381 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg3Trace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
