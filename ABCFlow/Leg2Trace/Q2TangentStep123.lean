/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState124
import ABCFlow.Leg2Data.Q2TangentState123
import ABCFlow.Leg2Trace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(331864588952905 : ℚ) / 1152921504606846976, (393425829671613 : ℚ) / 1152921504606846976⟩, ⟨(101007400727765 : ℚ) / 576460752303423488, (266782457602307 : ℚ) / 1152921504606846976⟩, ⟨(-470440029985919 : ℚ) / 1152921504606846976, (-409978353445651 : ℚ) / 1152921504606846976⟩], ![⟨(779467553524781 : ℚ) / 576460752303423488, (1868131298540607 : ℚ) / 1152921504606846976⟩, ⟨(1048637855080583 : ℚ) / 1152921504606846976, (170988987675779 : ℚ) / 144115188075855872⟩, ⟨(-1107610822353955 : ℚ) / 576460752303423488, (-1892923317096519 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg2Trace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
