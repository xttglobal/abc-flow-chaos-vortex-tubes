/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState136
import ABCFlow.Leg6Data.Q1TangentState135
import ABCFlow.Leg6Trace.Q1Step135

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step135 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step135
  inputBox := box135
  outputBox := box136
  tubeBox := ![![⟨(-355352856980153 : ℚ) / 1152921504606846976, (-39596465676791 : ℚ) / 144115188075855872⟩, ⟨(331416949114879 : ℚ) / 1152921504606846976, (179048689487873 : ℚ) / 576460752303423488⟩, ⟨(79433703146805 : ℚ) / 1152921504606846976, (141870307896061 : ℚ) / 1152921504606846976⟩], ![⟨(925605999303325 : ℚ) / 1152921504606846976, (563897720192211 : ℚ) / 576460752303423488⟩, ⟨(-1582018841780891 : ℚ) / 1152921504606846976, (-698154397238443 : ℚ) / 576460752303423488⟩, ⟨(213278465500287 : ℚ) / 1152921504606846976, (28351655216777 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step135_accepted : step135.check = true := by
  apply step135.check_of_parts ABCFlow.Leg6Trace.Q1.step135_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
