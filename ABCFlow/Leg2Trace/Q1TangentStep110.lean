/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState111
import ABCFlow.Leg2Data.Q1TangentState110
import ABCFlow.Leg2Trace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(3909564914605 : ℚ) / 288230376151711744, (2117618197791 : ℚ) / 72057594037927936⟩, ⟨(-297318761640299 : ℚ) / 1152921504606846976, (-250885025489501 : ℚ) / 1152921504606846976⟩, ⟨(-89521147252431 : ℚ) / 288230376151711744, (-316944256802719 : ℚ) / 1152921504606846976⟩], ![⟨(172083317086509 : ℚ) / 1152921504606846976, (243889357076413 : ℚ) / 1152921504606846976⟩, ⟨(-575796919986997 : ℚ) / 576460752303423488, (-119837771788601 : ℚ) / 144115188075855872⟩, ⟨(-1373644219162211 : ℚ) / 1152921504606846976, (-608588379632511 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg2Trace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
