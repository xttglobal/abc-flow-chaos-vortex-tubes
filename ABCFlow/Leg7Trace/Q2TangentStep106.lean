/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState107
import ABCFlow.Leg7Data.Q2TangentState106
import ABCFlow.Leg7Trace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-109187726880787 : ℚ) / 1152921504606846976, (-75588617090831 : ℚ) / 1152921504606846976⟩, ⟨(-178881628238623 : ℚ) / 288230376151711744, (-153948039892909 : ℚ) / 288230376151711744⟩, ⟨(-97639329448337 : ℚ) / 144115188075855872, (-677135478051481 : ℚ) / 1152921504606846976⟩], ![⟨(-65260627449519 : ℚ) / 288230376151711744, (-67082866339093 : ℚ) / 576460752303423488⟩, ⟨(-2573276201078461 : ℚ) / 1152921504606846976, (-2202362299731187 : ℚ) / 1152921504606846976⟩, ⟨(-338716741913651 : ℚ) / 144115188075855872, (-291581431315681 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg7Trace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
