/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState115
import ABCFlow.Leg3Data.Q2TangentState114
import ABCFlow.Leg3Trace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(18018987081353 : ℚ) / 288230376151711744, (89340431114559 : ℚ) / 1152921504606846976⟩, ⟨(-148951930083467 : ℚ) / 1152921504606846976, (-114573455925397 : ℚ) / 1152921504606846976⟩, ⟨(-128713051890759 : ℚ) / 576460752303423488, (-241698056372767 : ℚ) / 1152921504606846976⟩], ![⟨(202786493458239 : ℚ) / 576460752303423488, (487370648153513 : ℚ) / 1152921504606846976⟩, ⟨(-288329536792243 : ℚ) / 576460752303423488, (-416279788746771 : ℚ) / 1152921504606846976⟩, ⟨(-1093252215703713 : ℚ) / 1152921504606846976, (-517329585773051 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg3Trace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
