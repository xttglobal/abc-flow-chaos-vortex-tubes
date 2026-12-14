/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState96
import ABCFlow.Leg8Data.Q0TangentState95
import ABCFlow.Leg8Trace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-65106580464627 : ℚ) / 288230376151711744, (-57360468300915 : ℚ) / 288230376151711744⟩, ⟨(-1294259436730345 : ℚ) / 1152921504606846976, (-1212694873206597 : ℚ) / 1152921504606846976⟩, ⟨(-1337918028135985 : ℚ) / 1152921504606846976, (-313250462121445 : ℚ) / 288230376151711744⟩], ![⟨(-850174672147521 : ℚ) / 1152921504606846976, (-757890592084897 : ℚ) / 1152921504606846976⟩, ⟨(-4373460479652471 : ℚ) / 1152921504606846976, (-2040593759877863 : ℚ) / 576460752303423488⟩, ⟨(-4379886834541217 : ℚ) / 1152921504606846976, (-2034058453152933 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg8Trace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
