/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState42
import ABCFlow.Leg8Data.Q1TangentState41
import ABCFlow.Leg8Trace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(46772173441841 : ℚ) / 1152921504606846976, (54584509158335 : ℚ) / 1152921504606846976⟩, ⟨(-33067935365425 : ℚ) / 1152921504606846976, (-6836599686357 : ℚ) / 288230376151711744⟩, ⟨(15972924609167 : ℚ) / 576460752303423488, (1166471309567 : ℚ) / 36028797018963968⟩], ![⟨(213023040639533 : ℚ) / 1152921504606846976, (7930317964439 : ℚ) / 36028797018963968⟩, ⟨(-415221484008767 : ℚ) / 576460752303423488, (-820268743266809 : ℚ) / 1152921504606846976⟩, ⟨(-124665500051085 : ℚ) / 288230376151711744, (-446241043225051 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg8Trace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
