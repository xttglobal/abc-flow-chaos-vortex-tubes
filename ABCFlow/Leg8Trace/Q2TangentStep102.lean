/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState103
import ABCFlow.Leg8Data.Q2TangentState102
import ABCFlow.Leg8Trace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-96832416756791 : ℚ) / 576460752303423488, (-160741325366709 : ℚ) / 1152921504606846976⟩, ⟨(-957720569886121 : ℚ) / 1152921504606846976, (-212226293602409 : ℚ) / 288230376151711744⟩, ⟨(-128661520600891 : ℚ) / 144115188075855872, (-917848614601921 : ℚ) / 1152921504606846976⟩], ![⟨(-138528272314059 : ℚ) / 288230376151711744, (-431766555946531 : ℚ) / 1152921504606846976⟩, ⟨(-3271925179924985 : ℚ) / 1152921504606846976, (-1443481658293577 : ℚ) / 576460752303423488⟩, ⟨(-851886036446493 : ℚ) / 288230376151711744, (-377461601321389 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg8Trace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
