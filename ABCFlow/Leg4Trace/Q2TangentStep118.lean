/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState119
import ABCFlow.Leg4Data.Q2TangentState118
import ABCFlow.Leg4Trace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(32906373445523 : ℚ) / 288230376151711744, (158363695334019 : ℚ) / 1152921504606846976⟩, ⟨(-83526931725431 : ℚ) / 1152921504606846976, (-41438841744081 : ℚ) / 1152921504606846976⟩, ⟨(-296876693723585 : ℚ) / 1152921504606846976, (-143547783819911 : ℚ) / 576460752303423488⟩], ![⟨(563338711560105 : ℚ) / 1152921504606846976, (339375816610397 : ℚ) / 576460752303423488⟩, ⟨(-232705461002199 : ℚ) / 1152921504606846976, (-58094528970759 : ℚ) / 1152921504606846976⟩, ⟨(-564759239198915 : ℚ) / 576460752303423488, (-1060858576233813 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg4Trace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
