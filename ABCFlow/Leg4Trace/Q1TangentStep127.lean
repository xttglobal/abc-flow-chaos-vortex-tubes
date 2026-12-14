/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState128
import ABCFlow.Leg4Data.Q1TangentState127
import ABCFlow.Leg4Trace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(527141263233005 : ℚ) / 1152921504606846976, (19301269714861 : ℚ) / 36028797018963968⟩, ⟨(97975603380995 : ℚ) / 288230376151711744, (479317744103981 : ℚ) / 1152921504606846976⟩, ⟨(-43812978729821 : ℚ) / 72057594037927936, (-305825078579885 : ℚ) / 576460752303423488⟩], ![⟨(2138933606905547 : ℚ) / 1152921504606846976, (637141818924249 : ℚ) / 288230376151711744⟩, ⟨(418752176810793 : ℚ) / 288230376151711744, (1032395766632563 : ℚ) / 576460752303423488⟩, ⟨(-2901705921392239 : ℚ) / 1152921504606846976, (-2481337546014579 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg4Trace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
