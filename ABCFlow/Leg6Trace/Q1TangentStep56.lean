/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState57
import ABCFlow.Leg6Data.Q1TangentState56
import ABCFlow.Leg6Trace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(-20977042567345 : ℚ) / 576460752303423488, (-16578737173419 : ℚ) / 576460752303423488⟩, ⟨(-18043449334503 : ℚ) / 288230376151711744, (-62944312401539 : ℚ) / 1152921504606846976⟩, ⟨(50867139918011 : ℚ) / 1152921504606846976, (58308933327519 : ℚ) / 1152921504606846976⟩], ![⟨(-292881520346581 : ℚ) / 1152921504606846976, (-207966531549501 : ℚ) / 1152921504606846976⟩, ⟨(-668309163147345 : ℚ) / 1152921504606846976, (-141475430797089 : ℚ) / 288230376151711744⟩, ⟨(20581249435091 : ℚ) / 36028797018963968, (717430103283169 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg6Trace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
