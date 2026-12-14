/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState126
import ABCFlow.Leg6Data.Q0TangentState125
import ABCFlow.Leg6Trace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(-120917903252341 : ℚ) / 144115188075855872, (-898175137318545 : ℚ) / 1152921504606846976⟩, ⟨(103670769807391 : ℚ) / 144115188075855872, (13869861085087 : ℚ) / 18014398509481984⟩, ⟨(-687380142718191 : ℚ) / 1152921504606846976, (-305835767225559 : ℚ) / 576460752303423488⟩], ![⟨(3821609855519521 : ℚ) / 1152921504606846976, (4185451243134951 : ℚ) / 1152921504606846976⟩, ⟨(-4547309916529985 : ℚ) / 1152921504606846976, (-131686674942509 : ℚ) / 36028797018963968⟩, ⟨(3210300183140147 : ℚ) / 1152921504606846976, (3511332180906903 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg6Trace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
