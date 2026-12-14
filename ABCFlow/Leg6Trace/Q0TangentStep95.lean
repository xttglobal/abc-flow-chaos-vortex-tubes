/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState96
import ABCFlow.Leg6Data.Q0TangentState95
import ABCFlow.Leg6Trace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-29085581029187 : ℚ) / 1152921504606846976, (-25597197347873 : ℚ) / 1152921504606846976⟩, ⟨(-27414351215927 : ℚ) / 576460752303423488, (-25988636057479 : ℚ) / 576460752303423488⟩, ⟨(-40884222688283 : ℚ) / 576460752303423488, (-79577063673531 : ℚ) / 1152921504606846976⟩], ![⟨(78343621485277 : ℚ) / 1152921504606846976, (5972486655721 : ℚ) / 72057594037927936⟩, ⟨(-1047675378705 : ℚ) / 1125899906842624, (-531222410727183 : ℚ) / 576460752303423488⟩, ⟨(-942233629946485 : ℚ) / 1152921504606846976, (-929262233771193 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg6Trace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
