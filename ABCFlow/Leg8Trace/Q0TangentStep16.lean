/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState17
import ABCFlow.Leg8Data.Q0TangentState16
import ABCFlow.Leg8Trace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1530297587929 : ℚ) / 1152921504606846976, (444958782911 : ℚ) / 288230376151711744⟩, ⟨(-587629597539 : ℚ) / 1152921504606846976, (-237685400233 : ℚ) / 576460752303423488⟩, ⟨(249672432461 : ℚ) / 144115188075855872, (541423197667 : ℚ) / 288230376151711744⟩], ![⟨(-32119539603959 : ℚ) / 288230376151711744, (-27675333462679 : ℚ) / 288230376151711744⟩, ⟨(-431778829481149 : ℚ) / 1152921504606846976, (-101132135645893 : ℚ) / 288230376151711744⟩, ⟨(-399293483336717 : ℚ) / 1152921504606846976, (-23232321988625 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg8Trace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
