/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState73
import ABCFlow.Leg8Data.Q0TangentState72
import ABCFlow.Leg8Trace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(67573565030211 : ℚ) / 288230376151711744, (309181369974961 : ℚ) / 1152921504606846976⟩, ⟨(-305609692235265 : ℚ) / 1152921504606846976, (-270550678892839 : ℚ) / 1152921504606846976⟩, ⟨(14177280727623 : ℚ) / 1152921504606846976, (65835830365241 : ℚ) / 1152921504606846976⟩], ![⟨(287919983831989 : ℚ) / 288230376151711744, (686543431703963 : ℚ) / 576460752303423488⟩, ⟨(-1639836070920633 : ℚ) / 1152921504606846976, (-709894161406239 : ℚ) / 576460752303423488⟩, ⟨(254328596890301 : ℚ) / 576460752303423488, (189475973163575 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg8Trace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
