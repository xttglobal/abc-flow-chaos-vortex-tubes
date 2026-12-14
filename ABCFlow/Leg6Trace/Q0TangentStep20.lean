/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState21
import ABCFlow.Leg6Data.Q0TangentState20
import ABCFlow.Leg6Trace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(-17304065873709 : ℚ) / 1152921504606846976, (-16562963617645 : ℚ) / 1152921504606846976⟩, ⟨(-6703422822347 : ℚ) / 288230376151711744, (-6278542237427 : ℚ) / 288230376151711744⟩, ⟨(-646523355111 : ℚ) / 144115188075855872, (-3777220634433 : ℚ) / 1152921504606846976⟩], ![⟨(-207531717580925 : ℚ) / 1152921504606846976, (-186602839485285 : ℚ) / 1152921504606846976⟩, ⟨(207360998118715 : ℚ) / 576460752303423488, (14845952191365 : ℚ) / 36028797018963968⟩, ⟨(556615119986655 : ℚ) / 1152921504606846976, (631726209102913 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg6Trace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
