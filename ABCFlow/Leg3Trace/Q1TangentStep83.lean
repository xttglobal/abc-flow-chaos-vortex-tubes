/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState84
import ABCFlow.Leg3Data.Q1TangentState83
import ABCFlow.Leg3Trace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(75892090682981 : ℚ) / 1152921504606846976, (89045914488285 : ℚ) / 1152921504606846976⟩, ⟨(-72802852350293 : ℚ) / 288230376151711744, (-260498334873519 : ℚ) / 1152921504606846976⟩, ⟨(-331275065168787 : ℚ) / 1152921504606846976, (-294065640847687 : ℚ) / 1152921504606846976⟩], ![⟨(118244361211825 : ℚ) / 576460752303423488, (75007204554569 : ℚ) / 288230376151711744⟩, ⟨(-162211433011585 : ℚ) / 144115188075855872, (-1181451703124183 : ℚ) / 1152921504606846976⟩, ⟨(-293715039341593 : ℚ) / 288230376151711744, (-1007627330499911 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg3Trace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
