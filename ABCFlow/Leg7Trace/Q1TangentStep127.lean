/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState128
import ABCFlow.Leg7Data.Q1TangentState127
import ABCFlow.Leg7Trace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(608652916601491 : ℚ) / 1152921504606846976, (346442999510451 : ℚ) / 576460752303423488⟩, ⟨(57281607268505 : ℚ) / 144115188075855872, (268909030660345 : ℚ) / 576460752303423488⟩, ⟨(-776699838135007 : ℚ) / 1152921504606846976, (-693290531865515 : ℚ) / 1152921504606846976⟩], ![⟨(2592429661882657 : ℚ) / 1152921504606846976, (2996399305567533 : ℚ) / 1152921504606846976⟩, ⟨(513812549137909 : ℚ) / 288230376151711744, (303982360411403 : ℚ) / 144115188075855872⟩, ⟨(-842472628138997 : ℚ) / 288230376151711744, (-2954698448731639 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg7Trace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
