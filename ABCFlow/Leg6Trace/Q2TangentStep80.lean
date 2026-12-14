/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState81
import ABCFlow.Leg6Data.Q2TangentState80
import ABCFlow.Leg6Trace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(-24899949524055 : ℚ) / 1152921504606846976, (-21322490505505 : ℚ) / 1152921504606846976⟩, ⟨(-61594508245361 : ℚ) / 1152921504606846976, (-29851567188211 : ℚ) / 576460752303423488⟩, ⟨(-32188391853975 : ℚ) / 1152921504606846976, (-25757093137279 : ℚ) / 1152921504606846976⟩], ![⟨(-41469668542285 : ℚ) / 288230376151711744, (-64577207199779 : ℚ) / 576460752303423488⟩, ⟨(-208282643900947 : ℚ) / 288230376151711744, (-25862486959027 : ℚ) / 36028797018963968⟩, ⟨(-15891624062819 : ℚ) / 36028797018963968, (-108558325397157 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg6Trace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
