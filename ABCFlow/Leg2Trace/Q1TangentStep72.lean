/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState73
import ABCFlow.Leg2Data.Q1TangentState72
import ABCFlow.Leg2Trace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(232414539514075 : ℚ) / 1152921504606846976, (265635163567241 : ℚ) / 1152921504606846976⟩, ⟨(-262834246600899 : ℚ) / 1152921504606846976, (-232995231668841 : ℚ) / 1152921504606846976⟩, ⟨(4551232948515 : ℚ) / 576460752303423488, (6690983977287 : ℚ) / 144115188075855872⟩], ![⟨(141233026386125 : ℚ) / 144115188075855872, (1346311145102151 : ℚ) / 1152921504606846976⟩, ⟨(-402623383320975 : ℚ) / 288230376151711744, (-1395655598844601 : ℚ) / 1152921504606846976⟩, ⟨(487270712851479 : ℚ) / 1152921504606846976, (732150769333795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg2Trace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
