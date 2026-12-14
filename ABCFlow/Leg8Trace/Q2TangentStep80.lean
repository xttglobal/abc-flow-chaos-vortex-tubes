/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState81
import ABCFlow.Leg8Data.Q2TangentState80
import ABCFlow.Leg8Trace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(33573670674057 : ℚ) / 288230376151711744, (4615512051375 : ℚ) / 36028797018963968⟩, ⟨(-265735261028351 : ℚ) / 1152921504606846976, (-247190419291939 : ℚ) / 1152921504606846976⟩, ⟨(-17575678060137 : ℚ) / 72057594037927936, (-122038547071787 : ℚ) / 576460752303423488⟩], ![⟨(411604127445825 : ℚ) / 1152921504606846976, (240970448784269 : ℚ) / 576460752303423488⟩, ⟨(-1073351587042415 : ℚ) / 1152921504606846976, (-1028403199913671 : ℚ) / 1152921504606846976⟩, ⟨(-748292081035297 : ℚ) / 1152921504606846976, (-300665263101499 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg8Trace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
