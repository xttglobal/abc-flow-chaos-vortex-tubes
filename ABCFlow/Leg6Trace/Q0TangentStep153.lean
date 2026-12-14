/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState154
import ABCFlow.Leg6Data.Q0TangentState153
import ABCFlow.Leg6Trace.Q0Step153

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step153 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step153
  inputBox := box153
  outputBox := box154
  tubeBox := ![![⟨(211458297552125 : ℚ) / 1152921504606846976, (135560252496137 : ℚ) / 576460752303423488⟩, ⟨(378420449085335 : ℚ) / 288230376151711744, (1683993270233931 : ℚ) / 1152921504606846976⟩, ⟨(789148591898613 : ℚ) / 576460752303423488, (1743495367580131 : ℚ) / 1152921504606846976⟩], ![⟨(-91994079046627 : ℚ) / 144115188075855872, (-603160767417499 : ℚ) / 1152921504606846976⟩, ⟨(-4252174566034523 : ℚ) / 1152921504606846976, (-945386417374979 : ℚ) / 288230376151711744⟩, ⟨(-4082031635056229 : ℚ) / 1152921504606846976, (-3607576179622375 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step153_accepted : step153.check = true := by
  apply step153.check_of_parts ABCFlow.Leg6Trace.Q0.step153_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
