/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState59
import ABCFlow.Leg6Data.Q2TangentState58
import ABCFlow.Leg6Trace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(-63053144199427 : ℚ) / 1152921504606846976, (-51877294299685 : ℚ) / 1152921504606846976⟩, ⟨(-94290030609187 : ℚ) / 1152921504606846976, (-82582028838997 : ℚ) / 1152921504606846976⟩, ⟨(66569705347227 : ℚ) / 1152921504606846976, (75774152066451 : ℚ) / 1152921504606846976⟩], ![⟨(-248063570486499 : ℚ) / 576460752303423488, (-387795446996089 : ℚ) / 1152921504606846976⟩, ⟨(-56629195509141 : ℚ) / 72057594037927936, (-780475639306027 : ℚ) / 1152921504606846976⟩, ⟨(391780042964259 : ℚ) / 576460752303423488, (430056107943899 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg6Trace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
