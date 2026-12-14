/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState127
import ABCFlow.Leg4Data.Q3TangentState126
import ABCFlow.Leg4Trace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(455656846350287 : ℚ) / 1152921504606846976, (537974468196375 : ℚ) / 1152921504606846976⟩, ⟨(318889046816977 : ℚ) / 1152921504606846976, (401309018006777 : ℚ) / 1152921504606846976⟩, ⟨(-624429148219201 : ℚ) / 1152921504606846976, (-542709055340793 : ℚ) / 1152921504606846976⟩], ![⟨(1865032427704463 : ℚ) / 1152921504606846976, (34976914858737 : ℚ) / 18014398509481984⟩, ⟨(86855384320639 : ℚ) / 72057594037927936, (1756711192659871 : ℚ) / 1152921504606846976⟩, ⟨(-162277987846355 : ℚ) / 72057594037927936, (-552206244709713 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg4Trace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
