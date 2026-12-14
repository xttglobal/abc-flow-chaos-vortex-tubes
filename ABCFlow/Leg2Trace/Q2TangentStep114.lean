/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState115
import ABCFlow.Leg2Data.Q2TangentState114
import ABCFlow.Leg2Trace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(77991716860727 : ℚ) / 1152921504606846976, (96428987835379 : ℚ) / 1152921504606846976⟩, ⟨(-151978685676133 : ℚ) / 1152921504606846976, (-115901742571623 : ℚ) / 1152921504606846976⟩, ⟨(-268903273341399 : ℚ) / 1152921504606846976, (-253072412996691 : ℚ) / 1152921504606846976⟩], ![⟨(415908986122045 : ℚ) / 1152921504606846976, (499412166023295 : ℚ) / 1152921504606846976⟩, ⟨(-556345314425253 : ℚ) / 1152921504606846976, (-98945871033147 : ℚ) / 288230376151711744⟩, ⟨(-544483505845241 : ℚ) / 576460752303423488, (-258380622590317 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg2Trace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
