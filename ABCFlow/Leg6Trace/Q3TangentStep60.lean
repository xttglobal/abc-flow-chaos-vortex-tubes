/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState61
import ABCFlow.Leg6Data.Q3TangentState60
import ABCFlow.Leg6Trace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(-87765662852499 : ℚ) / 1152921504606846976, (-74949246766203 : ℚ) / 1152921504606846976⟩, ⟨(-29934902023637 : ℚ) / 288230376151711744, (-106599334874849 : ℚ) / 1152921504606846976⟩, ⟨(85223244497083 : ℚ) / 1152921504606846976, (95161580721211 : ℚ) / 1152921504606846976⟩], ![⟨(-735143192800545 : ℚ) / 1152921504606846976, (-610299720715685 : ℚ) / 1152921504606846976⟩, ⟨(-587645673238491 : ℚ) / 576460752303423488, (-1035904019482289 : ℚ) / 1152921504606846976⟩, ⟨(468751858641923 : ℚ) / 576460752303423488, (510420777320469 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg6Trace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
