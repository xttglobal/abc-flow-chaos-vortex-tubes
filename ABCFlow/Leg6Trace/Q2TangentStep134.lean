/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState135
import ABCFlow.Leg6Data.Q2TangentState134
import ABCFlow.Leg6Trace.Q2Step134

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step134 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step134
  inputBox := box134
  outputBox := box135
  tubeBox := ![![⟨(-49063172987755 : ℚ) / 144115188075855872, (-173576317733539 : ℚ) / 576460752303423488⟩, ⟨(173615785348217 : ℚ) / 576460752303423488, (383003466021703 : ℚ) / 1152921504606846976⟩, ⟨(17835008731631 : ℚ) / 1152921504606846976, (85033353064805 : ℚ) / 1152921504606846976⟩], ![⟨(1082469279359503 : ℚ) / 1152921504606846976, (659437099138219 : ℚ) / 576460752303423488⟩, ⟨(-1755736542862455 : ℚ) / 1152921504606846976, (-764523443096337 : ℚ) / 576460752303423488⟩, ⟨(105383982601801 : ℚ) / 288230376151711744, (686487957932155 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step134_accepted : step134.check = true := by
  apply step134.check_of_parts ABCFlow.Leg6Trace.Q2.step134_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
