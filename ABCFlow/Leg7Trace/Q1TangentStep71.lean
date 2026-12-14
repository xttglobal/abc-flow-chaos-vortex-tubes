/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState72
import ABCFlow.Leg7Data.Q1TangentState71
import ABCFlow.Leg7Trace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(11277506555161 : ℚ) / 36028797018963968, (415475648632069 : ℚ) / 1152921504606846976⟩, ⟨(-101150599248699 : ℚ) / 288230376151711744, (-352896933704541 : ℚ) / 1152921504606846976⟩, ⟨(119192429131847 : ℚ) / 1152921504606846976, (91943401029935 : ℚ) / 576460752303423488⟩], ![⟨(1705811127849525 : ℚ) / 1152921504606846976, (2027453545564323 : ℚ) / 1152921504606846976⟩, ⟨(-1160077365105663 : ℚ) / 576460752303423488, (-1995883191403671 : ℚ) / 1152921504606846976⟩, ⟨(267645205812197 : ℚ) / 288230376151711744, (701878887247117 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg7Trace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
