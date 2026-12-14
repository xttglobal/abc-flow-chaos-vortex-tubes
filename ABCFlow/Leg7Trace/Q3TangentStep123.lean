/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState124
import ABCFlow.Leg7Data.Q3TangentState123
import ABCFlow.Leg7Trace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(336082441790673 : ℚ) / 1152921504606846976, (201056319036781 : ℚ) / 576460752303423488⟩, ⟨(84886828240007 : ℚ) / 576460752303423488, (30278069097503 : ℚ) / 144115188075855872⟩, ⟨(-249361903478009 : ℚ) / 576460752303423488, (-434558903078173 : ℚ) / 1152921504606846976⟩], ![⟨(1448959401920955 : ℚ) / 1152921504606846976, (27439196103095 : ℚ) / 18014398509481984⟩, ⟨(208685797770947 : ℚ) / 288230376151711744, (1162832776024523 : ℚ) / 1152921504606846976⟩, ⟨(-2133633309605049 : ℚ) / 1152921504606846976, (-113238863132863 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg7Trace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
