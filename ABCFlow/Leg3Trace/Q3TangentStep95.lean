/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState96
import ABCFlow.Leg3Data.Q3TangentState95
import ABCFlow.Leg3Trace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-212332452108751 : ℚ) / 1152921504606846976, (-186408515616053 : ℚ) / 1152921504606846976⟩, ⟨(-1065025436671775 : ℚ) / 1152921504606846976, (-996189206570479 : ℚ) / 1152921504606846976⟩, ⟨(-1100219170220429 : ℚ) / 1152921504606846976, (-1028874404354201 : ℚ) / 1152921504606846976⟩], ![⟨(-421340968797731 : ℚ) / 576460752303423488, (-748615925431267 : ℚ) / 1152921504606846976⟩, ⟨(-4365109459115297 : ℚ) / 1152921504606846976, (-4066870658533227 : ℚ) / 1152921504606846976⟩, ⟨(-4371009982795321 : ℚ) / 1152921504606846976, (-2027199660324911 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg3Trace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
