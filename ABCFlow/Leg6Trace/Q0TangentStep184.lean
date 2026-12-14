/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState185
import ABCFlow.Leg6Data.Q0TangentState184
import ABCFlow.Leg6Trace.Q0Step184

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step184 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step184
  inputBox := box184
  outputBox := box185
  tubeBox := ![![⟨(-73581541860021 : ℚ) / 144115188075855872, (-59551820203325 : ℚ) / 144115188075855872⟩, ⟨(-373789916496035 : ℚ) / 1152921504606846976, (-130276998518403 : ℚ) / 576460752303423488⟩, ⟨(73529502540897 : ℚ) / 144115188075855872, (87448839395213 : ℚ) / 144115188075855872⟩], ![⟨(1517446078675651 : ℚ) / 1152921504606846976, (968681663845777 : ℚ) / 576460752303423488⟩, ⟨(459303785563711 : ℚ) / 576460752303423488, (1331080168909043 : ℚ) / 1152921504606846976⟩, ⟨(-551889003202659 : ℚ) / 288230376151711744, (-1757540680242799 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step184_accepted : step184.check = true := by
  apply step184.check_of_parts ABCFlow.Leg6Trace.Q0.step184_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
