/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState89
import ABCFlow.Leg7Data.Q0TangentState88
import ABCFlow.Leg7Trace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(1539451198707 : ℚ) / 576460752303423488, (32254034634459 : ℚ) / 1152921504606846976⟩, ⟨(-625616707980157 : ℚ) / 1152921504606846976, (-548035092791735 : ℚ) / 1152921504606846976⟩, ⟨(-340468028399553 : ℚ) / 576460752303423488, (-605858844142815 : ℚ) / 1152921504606846976⟩], ![⟨(-76035252297793 : ℚ) / 1152921504606846976, (24818287774799 : ℚ) / 1152921504606846976⟩, ⟨(-1143276337683605 : ℚ) / 576460752303423488, (-502612761055757 : ℚ) / 288230376151711744⟩, ⟨(-2237985341813523 : ℚ) / 1152921504606846976, (-1953766049302603 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg7Trace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
