/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState25
import ABCFlow.Leg8Data.Q2TangentState24
import ABCFlow.Leg8Trace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(4378150917375 : ℚ) / 1152921504606846976, (4965184376809 : ℚ) / 1152921504606846976⟩, ⟨(-193926408475 : ℚ) / 288230376151711744, (-602697627471 : ℚ) / 1152921504606846976⟩, ⟨(1032631370153 : ℚ) / 288230376151711744, (2278147606701 : ℚ) / 576460752303423488⟩], ![⟨(-17619032453335 : ℚ) / 576460752303423488, (-6690239501607 : ℚ) / 288230376151711744⟩, ⟨(-649595927217603 : ℚ) / 1152921504606846976, (-311473215333911 : ℚ) / 576460752303423488⟩, ⟨(-303669975728655 : ℚ) / 576460752303423488, (-291356213798949 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg8Trace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
