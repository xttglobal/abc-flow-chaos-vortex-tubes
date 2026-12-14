/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState24
import ABCFlow.Leg6Data.Q2TangentState23
import ABCFlow.Leg6Trace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(-881997245381 : ℚ) / 72057594037927936, (-12345449670087 : ℚ) / 1152921504606846976⟩, ⟨(-8184112799457 : ℚ) / 288230376151711744, (-1913465282869 : ℚ) / 72057594037927936⟩, ⟨(-10682953418963 : ℚ) / 1152921504606846976, (-8622760434851 : ℚ) / 1152921504606846976⟩], ![⟨(-270436158261561 : ℚ) / 1152921504606846976, (-31113798249475 : ℚ) / 144115188075855872⟩, ⟨(622267834901175 : ℚ) / 1152921504606846976, (709285221503049 : ℚ) / 1152921504606846976⟩, ⟨(201646995022727 : ℚ) / 288230376151711744, (905859801916211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg6Trace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
