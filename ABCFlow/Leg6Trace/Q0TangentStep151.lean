/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState152
import ABCFlow.Leg6Data.Q0TangentState151
import ABCFlow.Leg6Trace.Q0Step151

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step151 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step151
  inputBox := box151
  outputBox := box152
  tubeBox := ![![⟨(51153820771811 : ℚ) / 576460752303423488, (159931142827217 : ℚ) / 1152921504606846976⟩, ⟨(1209557195167925 : ℚ) / 1152921504606846976, (1372302871083309 : ℚ) / 1152921504606846976⟩, ⟨(160543697321731 : ℚ) / 144115188075855872, (720092960019121 : ℚ) / 576460752303423488⟩], ![⟨(-513532356177123 : ℚ) / 1152921504606846976, (-192875475448611 : ℚ) / 576460752303423488⟩, ⟨(-437879432034277 : ℚ) / 144115188075855872, (-3061801225896127 : ℚ) / 1152921504606846976⟩, ⟨(-831061671141045 : ℚ) / 288230376151711744, (-2882468854911139 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step151_accepted : step151.check = true := by
  apply step151.check_of_parts ABCFlow.Leg6Trace.Q0.step151_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
