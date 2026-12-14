/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState90
import ABCFlow.Leg6Data.Q0TangentState89
import ABCFlow.Leg6Trace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-1992288176341 : ℚ) / 144115188075855872, (-7558650160093 : ℚ) / 576460752303423488⟩, ⟨(-60591184742473 : ℚ) / 1152921504606846976, (-15079413087393 : ℚ) / 288230376151711744⟩, ⟨(-67957729860359 : ℚ) / 1152921504606846976, (-64800764768521 : ℚ) / 1152921504606846976⟩], ![⟨(4469887697493 : ℚ) / 1152921504606846976, (16474823833021 : ℚ) / 1152921504606846976⟩, ⟨(-499922525583439 : ℚ) / 576460752303423488, (-977043010989479 : ℚ) / 1152921504606846976⟩, ⟨(-904772566579619 : ℚ) / 1152921504606846976, (-873323185141207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg6Trace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
