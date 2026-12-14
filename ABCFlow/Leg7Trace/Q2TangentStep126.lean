/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState127
import ABCFlow.Leg7Data.Q2TangentState126
import ABCFlow.Leg7Trace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(527986889836991 : ℚ) / 1152921504606846976, (312435985010977 : ℚ) / 576460752303423488⟩, ⟨(188665793834215 : ℚ) / 576460752303423488, (236050753776285 : ℚ) / 576460752303423488⟩, ⟨(-355877082338101 : ℚ) / 576460752303423488, (-76935412694115 : ℚ) / 144115188075855872⟩], ![⟨(2257301128307565 : ℚ) / 1152921504606846976, (2712416127735595 : ℚ) / 1152921504606846976⟩, ⟨(1716009664059533 : ℚ) / 1152921504606846976, (2154984152600293 : ℚ) / 1152921504606846976⟩, ⟨(-1545078800397989 : ℚ) / 576460752303423488, (-2618808928120129 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg7Trace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
