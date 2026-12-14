/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState63
import ABCFlow.Leg6Data.Q1TangentState62
import ABCFlow.Leg6Trace.Q1Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(-27986125712359 : ℚ) / 288230376151711744, (-24783027408101 : ℚ) / 288230376151711744⟩, ⟨(-17978592532035 : ℚ) / 144115188075855872, (-130951361745777 : ℚ) / 1152921504606846976⟩, ⟨(102898240594427 : ℚ) / 1152921504606846976, (112308599299315 : ℚ) / 1152921504606846976⟩], ![⟨(-966105011561213 : ℚ) / 1152921504606846976, (-841005326486647 : ℚ) / 1152921504606846976⟩, ⟨(-1426695836383583 : ℚ) / 1152921504606846976, (-80621140848405 : ℚ) / 72057594037927936⟩, ⟨(4205745008205 : ℚ) / 4503599627370496, (1154207263475643 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg6Trace.Q1.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
