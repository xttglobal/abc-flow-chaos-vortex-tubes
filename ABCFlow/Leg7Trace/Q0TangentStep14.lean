/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState15
import ABCFlow.Leg7Data.Q0TangentState14
import ABCFlow.Leg7Trace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(503452048007 : ℚ) / 576460752303423488, (152752597571 : ℚ) / 144115188075855872⟩, ⟨(-411025476583 : ℚ) / 576460752303423488, (-85242560297 : ℚ) / 144115188075855872⟩, ⟨(404933223367 : ℚ) / 288230376151711744, (1730748640677 : ℚ) / 1152921504606846976⟩], ![⟨(-164654925471539 : ℚ) / 1152921504606846976, (-143289883157031 : ℚ) / 1152921504606846976⟩, ⟨(-379357487253293 : ℚ) / 1152921504606846976, (-87835138647695 : ℚ) / 288230376151711744⟩, ⟨(-177105506448847 : ℚ) / 576460752303423488, (-325786586491657 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg7Trace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
