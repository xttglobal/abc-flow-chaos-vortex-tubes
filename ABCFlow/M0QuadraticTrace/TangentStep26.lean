/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState27
import ABCFlow.M0QuadraticData.TangentState26
import ABCFlow.M0QuadraticTrace.Step26

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step26 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(-5181470785105 : ℚ) / 1152921504606846976, (-4547397012365 : ℚ) / 1152921504606846976⟩, ⟨(223397689149 : ℚ) / 288230376151711744, (1144392172299 : ℚ) / 1152921504606846976⟩, ⟨(-138425098553 : ℚ) / 36028797018963968, (-3990367118865 : ℚ) / 1152921504606846976⟩], ![⟨(59610739815927 : ℚ) / 1152921504606846976, (62220353957021 : ℚ) / 1152921504606846976⟩, ⟨(164172880907665 : ℚ) / 288230376151711744, (678936561714375 : ℚ) / 1152921504606846976⟩, ⟨(164622246144267 : ℚ) / 288230376151711744, (683960499311259 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts M0QuadraticTrace.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
