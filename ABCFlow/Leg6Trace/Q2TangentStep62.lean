/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState63
import ABCFlow.Leg6Data.Q2TangentState62
import ABCFlow.Leg6Trace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(-112010310880135 : ℚ) / 1152921504606846976, (-24796650784011 : ℚ) / 288230376151711744⟩, ⟨(-71948892423517 : ℚ) / 576460752303423488, (-131007612111801 : ℚ) / 1152921504606846976⟩, ⟨(102963280877623 : ℚ) / 1152921504606846976, (112386972064371 : ℚ) / 1152921504606846976⟩], ![⟨(-968212708877741 : ℚ) / 1152921504606846976, (-842859860523963 : ℚ) / 1152921504606846976⟩, ⟨(-357233373641845 : ℚ) / 288230376151711744, (-1291906523435045 : ℚ) / 1152921504606846976⟩, ⟨(539246800353913 : ℚ) / 576460752303423488, (1156295420337541 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg6Trace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
