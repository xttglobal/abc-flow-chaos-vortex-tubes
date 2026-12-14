/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState105
import ABCFlow.Leg2Data.Q3TangentState104
import ABCFlow.Leg2Trace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-28349055771163 : ℚ) / 288230376151711744, (-21279131888649 : ℚ) / 288230376151711744⟩, ⟨(-656446745640941 : ℚ) / 1152921504606846976, (-568783609591973 : ℚ) / 1152921504606846976⟩, ⟨(-713736597203183 : ℚ) / 1152921504606846976, (-622813679392035 : ℚ) / 1152921504606846976⟩], ![⟨(-329745499504003 : ℚ) / 1152921504606846976, (-212662791403939 : ℚ) / 1152921504606846976⟩, ⟨(-321478153839575 : ℚ) / 144115188075855872, (-2218862302788703 : ℚ) / 1152921504606846976⟩, ⟨(-676171821012269 : ℚ) / 288230376151711744, (-2346366059484385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg2Trace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
