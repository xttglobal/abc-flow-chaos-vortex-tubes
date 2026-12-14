/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState56
import ABCFlow.Leg8Data.Q0TangentState55
import ABCFlow.Leg8Trace.Q0Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(25644875652401 : ℚ) / 72057594037927936, (58839458712487 : ℚ) / 144115188075855872⟩, ⟨(-99777991839097 : ℚ) / 288230376151711744, (-170796000575763 : ℚ) / 576460752303423488⟩, ⟨(155567607773157 : ℚ) / 576460752303423488, (5614927370809 : ℚ) / 18014398509481984⟩], ![⟨(2095091178746207 : ℚ) / 1152921504606846976, (1207764052827263 : ℚ) / 576460752303423488⟩, ⟨(-2495803017185019 : ℚ) / 1152921504606846976, (-2197699552346379 : ℚ) / 1152921504606846976⟩, ⟨(1440946775877173 : ℚ) / 1152921504606846976, (1742772695539115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg8Trace.Q0.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
