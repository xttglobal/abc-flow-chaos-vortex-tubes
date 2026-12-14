/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState69
import ABCFlow.Leg8Data.Q1TangentState68
import ABCFlow.Leg8Trace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(433882525875661 : ℚ) / 1152921504606846976, (247373242147703 : ℚ) / 576460752303423488⟩, ⟨(-477737913296839 : ℚ) / 1152921504606846976, (-420213400979513 : ℚ) / 1152921504606846976⟩, ⟨(28288844176083 : ℚ) / 144115188075855872, (293178767258185 : ℚ) / 1152921504606846976⟩], ![⟨(2071479005335697 : ℚ) / 1152921504606846976, (2416000570601961 : ℚ) / 1152921504606846976⟩, ⟨(-1341058036037053 : ℚ) / 576460752303423488, (-73103523701639 : ℚ) / 36028797018963968⟩, ⟨(383932370054395 : ℚ) / 288230376151711744, (1869278757964663 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg8Trace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
