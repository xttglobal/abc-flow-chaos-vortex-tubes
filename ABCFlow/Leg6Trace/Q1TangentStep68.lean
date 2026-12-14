/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState69
import ABCFlow.Leg6Data.Q1TangentState68
import ABCFlow.Leg6Trace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(-59717502731981 : ℚ) / 576460752303423488, (-55069447754551 : ℚ) / 576460752303423488⟩, ⟨(-18278196049869 : ℚ) / 144115188075855872, (-68072470876161 : ℚ) / 576460752303423488⟩, ⟨(5460804668367 : ℚ) / 72057594037927936, (99736367472373 : ℚ) / 1152921504606846976⟩], ![⟨(-262842329988241 : ℚ) / 288230376151711744, (-482258371991029 : ℚ) / 576460752303423488⟩, ⟨(-1502644208454601 : ℚ) / 1152921504606846976, (-353514426838743 : ℚ) / 288230376151711744⟩, ⟨(202354246282823 : ℚ) / 288230376151711744, (236770993170441 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg6Trace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
