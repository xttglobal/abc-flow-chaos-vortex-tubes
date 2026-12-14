/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState14
import ABCFlow.Leg4Data.Q2TangentState13
import ABCFlow.Leg4Trace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(80816421349 : ℚ) / 144115188075855872, (817023455453 : ℚ) / 1152921504606846976⟩, ⟨(-749330788467 : ℚ) / 1152921504606846976, (-155742248093 : ℚ) / 288230376151711744⟩, ⟨(312680410741 : ℚ) / 288230376151711744, (663205200885 : ℚ) / 576460752303423488⟩], ![⟨(-188149852073625 : ℚ) / 1152921504606846976, (-164813283423347 : ℚ) / 1152921504606846976⟩, ⟨(-350614787715307 : ℚ) / 1152921504606846976, (-323630104080489 : ℚ) / 1152921504606846976⟩, ⟨(-317194454321365 : ℚ) / 1152921504606846976, (-288912774588941 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg4Trace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
