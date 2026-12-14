/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState27
import ABCFlow.Leg7Data.Q1TangentState26
import ABCFlow.Leg7Trace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5248391766801 : ℚ) / 1152921504606846976, (5957641123689 : ℚ) / 1152921504606846976⟩, ⟨(-1185926814297 : ℚ) / 1152921504606846976, (-461308948187 : ℚ) / 576460752303423488⟩, ⟨(292206658139 : ℚ) / 72057594037927936, (5167832019581 : ℚ) / 1152921504606846976⟩], ![⟨(-9943043439861 : ℚ) / 576460752303423488, (-12212658626481 : ℚ) / 1152921504606846976⟩, ⟨(-182329796618061 : ℚ) / 288230376151711744, (-701196997211657 : ℚ) / 1152921504606846976⟩, ⟨(-684869910636221 : ℚ) / 1152921504606846976, (-164935126906197 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg7Trace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
