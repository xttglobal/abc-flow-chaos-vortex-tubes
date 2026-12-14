/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState74
import ABCFlow.Leg4Data.Q1TangentState73
import ABCFlow.Leg4Trace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(248028503026013 : ℚ) / 1152921504606846976, (142357268654009 : ℚ) / 576460752303423488⟩, ⟨(-283401512340953 : ℚ) / 1152921504606846976, (-249910926430591 : ℚ) / 1152921504606846976⟩, ⟨(880489906095 : ℚ) / 36028797018963968, (19044317633095 : ℚ) / 288230376151711744⟩], ![⟨(562940619666909 : ℚ) / 576460752303423488, (1345701797985895 : ℚ) / 1152921504606846976⟩, ⟨(-49739451970551 : ℚ) / 36028797018963968, (-1371673026449025 : ℚ) / 1152921504606846976⟩, ⟨(69585121408451 : ℚ) / 144115188075855872, (801715146257725 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg4Trace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
