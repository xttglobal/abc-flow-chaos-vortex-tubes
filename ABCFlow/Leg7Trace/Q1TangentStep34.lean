/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState35
import ABCFlow.Leg7Data.Q1TangentState34
import ABCFlow.Leg7Trace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(15192789781189 : ℚ) / 1152921504606846976, (2188650172663 : ℚ) / 144115188075855872⟩, ⟨(-7400250616379 : ℚ) / 1152921504606846976, (-5999246431179 : ℚ) / 1152921504606846976⟩, ⟨(11094124703585 : ℚ) / 1152921504606846976, (12549654798749 : ℚ) / 1152921504606846976⟩], ![⟨(12721653467383 : ℚ) / 288230376151711744, (64320098136113 : ℚ) / 1152921504606846976⟩, ⟨(-864768567929155 : ℚ) / 1152921504606846976, (-853231527014763 : ℚ) / 1152921504606846976⟩, ⟨(-757390954561141 : ℚ) / 1152921504606846976, (-750337208179919 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg7Trace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
