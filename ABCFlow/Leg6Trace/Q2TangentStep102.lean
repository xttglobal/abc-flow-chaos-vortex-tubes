/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState103
import ABCFlow.Leg6Data.Q2TangentState102
import ABCFlow.Leg6Trace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-78240301928381 : ℚ) / 1152921504606846976, (-67101953900681 : ℚ) / 1152921504606846976⟩, ⟨(-287474386663 : ℚ) / 18014398509481984, (-2089179604367 : ℚ) / 288230376151711744⟩, ⟨(-26304928773753 : ℚ) / 288230376151711744, (-49871712939271 : ℚ) / 576460752303423488⟩], ![⟨(131199712475995 : ℚ) / 576460752303423488, (77962610421587 : ℚ) / 288230376151711744⟩, ⟨(-1099090468766309 : ℚ) / 1152921504606846976, (-271815126107337 : ℚ) / 288230376151711744⟩, ⟨(-713322102525051 : ℚ) / 1152921504606846976, (-322508888352301 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg6Trace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
