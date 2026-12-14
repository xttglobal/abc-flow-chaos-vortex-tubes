/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState113
import ABCFlow.Leg7Data.Q3TangentState112
import ABCFlow.Leg7Trace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(36522725534479 : ℚ) / 1152921504606846976, (28947252705617 : ℚ) / 576460752303423488⟩, ⟨(-320909398286583 : ℚ) / 1152921504606846976, (-267890346346745 : ℚ) / 1152921504606846976⟩, ⟨(-50228661732637 : ℚ) / 144115188075855872, (-358325973320897 : ℚ) / 1152921504606846976⟩], ![⟨(64048364859747 : ℚ) / 288230376151711744, (336168312260231 : ℚ) / 1152921504606846976⟩, ⟨(-1151652640694007 : ℚ) / 1152921504606846976, (-943650788177497 : ℚ) / 1152921504606846976⟩, ⟨(-1436352309737243 : ℚ) / 1152921504606846976, (-160184212701715 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg7Trace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
