/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState52
import ABCFlow.Leg6Data.Q2TangentState51
import ABCFlow.Leg6Trace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(-8399893322451 : ℚ) / 1152921504606846976, (-525547447705 : ℚ) / 144115188075855872⟩, ⟨(-18854119867245 : ℚ) / 576460752303423488, (-16888353027115 : ℚ) / 576460752303423488⟩, ⟨(26124482653007 : ℚ) / 1152921504606846976, (29714231041243 : ℚ) / 1152921504606846976⟩], ![⟨(25366355118541 : ℚ) / 1152921504606846976, (32051034930441 : ℚ) / 576460752303423488⟩, ⟨(-262865435997359 : ℚ) / 1152921504606846976, (-205286472537249 : ℚ) / 1152921504606846976⟩, ⟨(125161348164315 : ℚ) / 288230376151711744, (32310469599963 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg6Trace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
