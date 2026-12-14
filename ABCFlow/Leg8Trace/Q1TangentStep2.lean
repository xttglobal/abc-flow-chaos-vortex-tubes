/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState3
import ABCFlow.Leg8Trace.Q1TangentStep1
import ABCFlow.Leg8Trace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-207959119559 : ℚ) / 288230376151711744, (-397788848781 : ℚ) / 576460752303423488⟩, ⟨(-2119734507761 : ℚ) / 1152921504606846976, (-1010281889039 : ℚ) / 576460752303423488⟩, ⟨(476481599541 : ℚ) / 1152921504606846976, (718096399155 : ℚ) / 1152921504606846976⟩], ![⟨(-378762590709765 : ℚ) / 1152921504606846976, (-376752415059875 : ℚ) / 1152921504606846976⟩, ⟨(37812585845835 : ℚ) / 1152921504606846976, (43188320638259 : ℚ) / 576460752303423488⟩, ⟨(-19797352403211 : ℚ) / 576460752303423488, (-1590797174131 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg8Trace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
