/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState103
import ABCFlow.Leg4Data.Q3TangentState102
import ABCFlow.Leg4Trace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-218418921906657 : ℚ) / 1152921504606846976, (-48304682188041 : ℚ) / 288230376151711744⟩, ⟨(-540905054293147 : ℚ) / 576460752303423488, (-982590796498971 : ℚ) / 1152921504606846976⟩, ⟨(-572514381037179 : ℚ) / 576460752303423488, (-1047478833972523 : ℚ) / 1152921504606846976⟩], ![⟨(-686118266284677 : ℚ) / 1152921504606846976, (-583583165770089 : ℚ) / 1152921504606846976⟩, ⟨(-3782510973200423 : ℚ) / 1152921504606846976, (-1706796189436425 : ℚ) / 576460752303423488⟩, ⟨(-975750832356185 : ℚ) / 288230376151711744, (-3543651055635175 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg4Trace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
