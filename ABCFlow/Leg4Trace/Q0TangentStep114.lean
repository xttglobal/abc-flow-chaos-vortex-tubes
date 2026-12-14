/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState115
import ABCFlow.Leg4Data.Q0TangentState114
import ABCFlow.Leg4Trace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(7313728498487 : ℚ) / 144115188075855872, (19317285927359 : ℚ) / 288230376151711744⟩, ⟨(-29101815317113 : ℚ) / 144115188075855872, (-47225211171175 : ℚ) / 288230376151711744⟩, ⟨(-331577012932089 : ℚ) / 1152921504606846976, (-302846352321909 : ℚ) / 1152921504606846976⟩], ![⟨(295397696067281 : ℚ) / 1152921504606846976, (367431299868229 : ℚ) / 1152921504606846976⟩, ⟨(-49244973617299 : ℚ) / 72057594037927936, (-618968000045929 : ℚ) / 1152921504606846976⟩, ⟨(-289531254260111 : ℚ) / 288230376151711744, (-1059443526278519 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg4Trace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
