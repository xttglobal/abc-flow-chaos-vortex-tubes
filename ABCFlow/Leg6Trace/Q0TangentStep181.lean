/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState182
import ABCFlow.Leg6Data.Q0TangentState181
import ABCFlow.Leg6Trace.Q0Step181

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step181 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step181
  inputBox := box181
  outputBox := box182
  tubeBox := ![![⟨(-187311641092785 : ℚ) / 576460752303423488, (-4707613444899 : ℚ) / 18014398509481984⟩, ⟨(-16028275829785 : ℚ) / 144115188075855872, (-2910469016329 : ℚ) / 72057594037927936⟩, ⟨(444771065927183 : ℚ) / 1152921504606846976, (254365107206261 : ℚ) / 576460752303423488⟩], ![⟨(992785940551671 : ℚ) / 1152921504606846976, (39518325427785 : ℚ) / 36028797018963968⟩, ⟨(256271226371213 : ℚ) / 1152921504606846976, (270394172628547 : ℚ) / 576460752303423488⟩, ⟨(-768096133635475 : ℚ) / 576460752303423488, (-630028331077903 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step181_accepted : step181.check = true := by
  apply step181.check_of_parts ABCFlow.Leg6Trace.Q0.step181_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
