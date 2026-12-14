/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState135
import ABCFlow.Leg6Data.Q3TangentState134
import ABCFlow.Leg6Trace.Q3Step134

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step134 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step134
  inputBox := box134
  outputBox := box135
  tubeBox := ![![⟨(-98277197416109 : ℚ) / 288230376151711744, (-347656471342511 : ℚ) / 1152921504606846976⟩, ⟨(347579633771933 : ℚ) / 1152921504606846976, (383467776943283 : ℚ) / 1152921504606846976⟩, ⟨(8599123201081 : ℚ) / 576460752303423488, (42241547810027 : ℚ) / 576460752303423488⟩], ![⟨(1087156736030301 : ℚ) / 1152921504606846976, (1324481065384609 : ℚ) / 1152921504606846976⟩, ⟨(-220216075588785 : ℚ) / 144115188075855872, (-767054197342281 : ℚ) / 576460752303423488⟩, ⟨(105999777364683 : ℚ) / 288230376151711744, (344940281852323 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step134_accepted : step134.check = true := by
  apply step134.check_of_parts ABCFlow.Leg6Trace.Q3.step134_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
