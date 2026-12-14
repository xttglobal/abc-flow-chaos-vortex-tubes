/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState35
import ABCFlow.Leg8Data.Q3TangentState34
import ABCFlow.Leg8Trace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(16563508364331 : ℚ) / 1152921504606846976, (19123053621541 : ℚ) / 1152921504606846976⟩, ⟨(-8372901345335 : ℚ) / 1152921504606846976, (-212000581617 : ℚ) / 36028797018963968⟩, ⟨(6042490342667 : ℚ) / 576460752303423488, (1713374586177 : ℚ) / 144115188075855872⟩], ![⟨(55296578756635 : ℚ) / 1152921504606846976, (69639917449373 : ℚ) / 1152921504606846976⟩, ⟨(-802557085007061 : ℚ) / 1152921504606846976, (-12411906919407 : ℚ) / 18014398509481984⟩, ⟨(-344977615167539 : ℚ) / 576460752303423488, (-678662323112367 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg8Trace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
