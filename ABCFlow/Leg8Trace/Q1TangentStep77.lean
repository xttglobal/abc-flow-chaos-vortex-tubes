/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState78
import ABCFlow.Leg8Data.Q1TangentState77
import ABCFlow.Leg8Trace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(42877906818089 : ℚ) / 288230376151711744, (189137380622009 : ℚ) / 1152921504606846976⟩, ⟨(-229377265541973 : ℚ) / 1152921504606846976, (-224989052156777 : ℚ) / 1152921504606846976⟩, ⟨(-175009358730433 : ℚ) / 1152921504606846976, (-8651228552535 : ℚ) / 72057594037927936⟩], ![⟨(598708208669139 : ℚ) / 1152921504606846976, (87460059054529 : ℚ) / 144115188075855872⟩, ⟨(-267584438110009 : ℚ) / 288230376151711744, (-502991056398361 : ℚ) / 576460752303423488⟩, ⟨(-328144768765253 : ℚ) / 1152921504606846976, (-169416094567519 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg8Trace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
