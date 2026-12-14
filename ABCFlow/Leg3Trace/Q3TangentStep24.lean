/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState25
import ABCFlow.Leg3Data.Q3TangentState24
import ABCFlow.Leg3Trace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(893489115997 : ℚ) / 288230376151711744, (4053918749567 : ℚ) / 1152921504606846976⟩, ⟨(-317296332469 : ℚ) / 576460752303423488, (-61524250519 : ℚ) / 144115188075855872⟩, ⟨(1686269199757 : ℚ) / 576460752303423488, (1860206190923 : ℚ) / 576460752303423488⟩], ![⟨(-17772378688027 : ℚ) / 576460752303423488, (-3386871082095 : ℚ) / 144115188075855872⟩, ⟨(-323478125856385 : ℚ) / 576460752303423488, (-620640844772003 : ℚ) / 1152921504606846976⟩, ⟨(-604683055626027 : ℚ) / 1152921504606846976, (-290162251687959 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg3Trace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
