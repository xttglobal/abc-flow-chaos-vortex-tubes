/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState123
import ABCFlow.Leg6Data.Q2TangentState122
import ABCFlow.Leg6Trace.Q2Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(-1036480495526925 : ℚ) / 1152921504606846976, (-494435750627097 : ℚ) / 576460752303423488⟩, ⟨(437694622936213 : ℚ) / 576460752303423488, (932122452314349 : ℚ) / 1152921504606846976⟩, ⟨(-193448855099035 : ℚ) / 288230376151711744, (-743223761268071 : ℚ) / 1152921504606846976⟩], ![⟨(2176189697120581 : ℚ) / 576460752303423488, (4573095476660479 : ℚ) / 1152921504606846976⟩, ⟨(-1213564656220301 : ℚ) / 288230376151711744, (-2299939845308857 : ℚ) / 576460752303423488⟩, ⟨(443771781148819 : ℚ) / 144115188075855872, (3786213363700691 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg6Trace.Q2.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
