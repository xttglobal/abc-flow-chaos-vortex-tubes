/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState110
import ABCFlow.Leg6Data.Q1TangentState109
import ABCFlow.Leg6Trace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-231588767079789 : ℚ) / 1152921504606846976, (-197223603146353 : ℚ) / 1152921504606846976⟩, ⟨(96949103713491 : ℚ) / 1152921504606846976, (127395300793889 : ℚ) / 1152921504606846976⟩, ⟨(-49602312747745 : ℚ) / 288230376151711744, (-175506048316625 : ℚ) / 1152921504606846976⟩], ![⟨(51772987099237 : ℚ) / 72057594037927936, (983802820104281 : ℚ) / 1152921504606846976⟩, ⟨(-1443869979604893 : ℚ) / 1152921504606846976, (-1338408802766097 : ℚ) / 1152921504606846976⟩, ⟨(-14527319040563 : ℚ) / 1152921504606846976, (38552919959817 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg6Trace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
