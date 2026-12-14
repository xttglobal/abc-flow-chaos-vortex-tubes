/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState40
import ABCFlow.Leg7Data.Q1TangentState39
import ABCFlow.Leg7Trace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(15681603036809 : ℚ) / 576460752303423488, (18227266993493 : ℚ) / 576460752303423488⟩, ⟨(-2491193730219 : ℚ) / 144115188075855872, (-8212228820563 : ℚ) / 576460752303423488⟩, ⟨(2677464606141 : ℚ) / 144115188075855872, (6192506692493 : ℚ) / 288230376151711744⟩], ![⟨(139476752583967 : ℚ) / 1152921504606846976, (5223729864189 : ℚ) / 36028797018963968⟩, ⟨(-110488987900977 : ℚ) / 144115188075855872, (-879789836358313 : ℚ) / 1152921504606846976⟩, ⟨(-669890113443735 : ℚ) / 1152921504606846976, (-317006268291321 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg7Trace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
