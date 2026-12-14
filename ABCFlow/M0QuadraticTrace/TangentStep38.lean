/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState39
import ABCFlow.M0QuadraticData.TangentState38
import ABCFlow.M0QuadraticTrace.Step38

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step38 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(-3527651743231 : ℚ) / 144115188075855872, (-24225619827767 : ℚ) / 1152921504606846976⟩, ⟨(3110386056491 : ℚ) / 288230376151711744, (15129707092207 : ℚ) / 1152921504606846976⟩, ⟨(-19782735729905 : ℚ) / 1152921504606846976, (-17024347525245 : ℚ) / 1152921504606846976⟩], ![⟨(33549009706939 : ℚ) / 288230376151711744, (156739724284857 : ℚ) / 1152921504606846976⟩, ⟨(604372116998299 : ℚ) / 1152921504606846976, (320162146035483 : ℚ) / 576460752303423488⟩, ⟨(197704658775889 : ℚ) / 288230376151711744, (793126463927367 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts M0QuadraticTrace.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
