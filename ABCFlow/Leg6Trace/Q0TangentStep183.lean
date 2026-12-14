/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState184
import ABCFlow.Leg6Data.Q0TangentState183
import ABCFlow.Leg6Trace.Q0Step183

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step183 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step183
  inputBox := box183
  outputBox := box184
  tubeBox := ![![⟨(-31675598345407 : ℚ) / 72057594037927936, (-102213630554515 : ℚ) / 288230376151711744⟩, ⟨(-283854796548021 : ℚ) / 1152921504606846976, (-11394759554265 : ℚ) / 72057594037927936⟩, ⟨(528966908375677 : ℚ) / 1152921504606846976, (623848264084843 : ℚ) / 1152921504606846976⟩], ![⟨(1312747800415173 : ℚ) / 1152921504606846976, (419595843629193 : ℚ) / 288230376151711744⟩, ⟨(337531050384007 : ℚ) / 576460752303423488, (1040148100159201 : ℚ) / 1152921504606846976⟩, ⟨(-1945607701168521 : ℚ) / 1152921504606846976, (-389123640571219 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step183_accepted : step183.check = true := by
  apply step183.check_of_parts ABCFlow.Leg6Trace.Q0.step183_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
