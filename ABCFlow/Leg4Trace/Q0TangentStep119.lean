/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState120
import ABCFlow.Leg4Data.Q0TangentState119
import ABCFlow.Leg4Trace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(154818325517373 : ℚ) / 1152921504606846976, (185329456811311 : ℚ) / 1152921504606846976⟩, ⟨(-22240188552201 : ℚ) / 576460752303423488, (-145273279429 : ℚ) / 288230376151711744⟩, ⟨(-309837369972545 : ℚ) / 1152921504606846976, (-292588020450415 : ℚ) / 1152921504606846976⟩], ![⟨(323313526873013 : ℚ) / 576460752303423488, (778808739757539 : ℚ) / 1152921504606846976⟩, ⟨(-77929576680343 : ℚ) / 1152921504606846976, (806400831973 : ℚ) / 9007199254740992⟩, ⟨(-37129604157631 : ℚ) / 36028797018963968, (-1088563895127073 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg4Trace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
