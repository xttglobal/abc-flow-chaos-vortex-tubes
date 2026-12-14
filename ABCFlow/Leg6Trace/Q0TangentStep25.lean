/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState26
import ABCFlow.Leg6Data.Q0TangentState25
import ABCFlow.Leg6Trace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(-10254610494459 : ℚ) / 1152921504606846976, (-7777856147737 : ℚ) / 1152921504606846976⟩, ⟨(-37113635478611 : ℚ) / 1152921504606846976, (-34883494138417 : ℚ) / 1152921504606846976⟩, ⟨(-7490355421713 : ℚ) / 576460752303423488, (-3193274957015 : ℚ) / 288230376151711744⟩], ![⟨(-151503302123749 : ℚ) / 576460752303423488, (-2224871758519 : ℚ) / 9007199254740992⟩, ⟨(400044821349213 : ℚ) / 576460752303423488, (895841483900821 : ℚ) / 1152921504606846976⟩, ⟨(62902253646317 : ℚ) / 72057594037927936, (1110812365352527 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg6Trace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
