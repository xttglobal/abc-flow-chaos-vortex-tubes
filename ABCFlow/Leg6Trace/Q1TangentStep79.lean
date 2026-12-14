/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState80
import ABCFlow.Leg6Data.Q1TangentState79
import ABCFlow.Leg6Trace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(-3556025047501 : ℚ) / 144115188075855872, (-24122671284467 : ℚ) / 1152921504606846976⟩, ⟨(-63462895800283 : ℚ) / 1152921504606846976, (-30401912361279 : ℚ) / 576460752303423488⟩, ⟨(-13218770531101 : ℚ) / 576460752303423488, (-19362559116965 : ℚ) / 1152921504606846976⟩], ![⟨(-100831241977521 : ℚ) / 576460752303423488, (-39667069796315 : ℚ) / 288230376151711744⟩, ⟨(-208720868637773 : ℚ) / 288230376151711744, (-411499405081955 : ℚ) / 576460752303423488⟩, ⟨(-441384664955063 : ℚ) / 1152921504606846976, (-180240813022737 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg6Trace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
