/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState179
import ABCFlow.Leg6Data.Q2TangentState178
import ABCFlow.Leg6Trace.Q2Step178

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step178 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step178
  inputBox := box178
  outputBox := box179
  tubeBox := ![![⟨(-59314554819445 : ℚ) / 288230376151711744, (-95412784119699 : ℚ) / 576460752303423488⟩, ⟨(57548043680843 : ℚ) / 1152921504606846976, (62218062706157 : ℚ) / 576460752303423488⟩, ⟨(394373477603551 : ℚ) / 1152921504606846976, (418680020045469 : ℚ) / 1152921504606846976⟩], ![⟨(684454259178779 : ℚ) / 1152921504606846976, (212647466867555 : ℚ) / 288230376151711744⟩, ⟨(-8265865072075 : ℚ) / 36028797018963968, (-2293170056265 : ℚ) / 72057594037927936⟩, ⟨(-1182964697195691 : ℚ) / 1152921504606846976, (-523686419542559 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step178_accepted : step178.check = true := by
  apply step178.check_of_parts ABCFlow.Leg6Trace.Q2.step178_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
