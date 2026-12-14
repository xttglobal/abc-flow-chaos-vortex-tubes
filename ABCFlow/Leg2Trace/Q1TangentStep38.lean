/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState39
import ABCFlow.Leg2Data.Q1TangentState38
import ABCFlow.Leg2Trace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(13063456101129 : ℚ) / 576460752303423488, (30371867602867 : ℚ) / 1152921504606846976⟩, ⟨(-16456624974173 : ℚ) / 1152921504606846976, (-13528738238229 : ℚ) / 1152921504606846976⟩, ⟨(4515242147017 : ℚ) / 288230376151711744, (20863030357965 : ℚ) / 1152921504606846976⟩], ![⟨(125471098021703 : ℚ) / 1152921504606846976, (37750564551711 : ℚ) / 288230376151711744⟩, ⟨(-402301565427939 : ℚ) / 576460752303423488, (-400642810837527 : ℚ) / 576460752303423488⟩, ⟨(-303060850654087 : ℚ) / 576460752303423488, (-286456983280509 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg2Trace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
