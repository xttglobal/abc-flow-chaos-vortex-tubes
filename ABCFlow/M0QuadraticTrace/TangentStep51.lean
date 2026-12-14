/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState52
import ABCFlow.M0QuadraticData.TangentState51
import ABCFlow.M0QuadraticTrace.Step51

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step51 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(-217507506830439 : ℚ) / 1152921504606846976, (-185356205593937 : ℚ) / 1152921504606846976⟩, ⟨(16800788626247 : ℚ) / 144115188075855872, (160105153306795 : ℚ) / 1152921504606846976⟩, ⟨(-87490245019061 : ℚ) / 576460752303423488, (-146641614262507 : ℚ) / 1152921504606846976⟩], ![⟨(1014699995604171 : ℚ) / 1152921504606846976, (1212102581947077 : ℚ) / 1152921504606846976⟩, ⟨(-303720186662791 : ℚ) / 576460752303423488, (-410908081848473 : ℚ) / 1152921504606846976⟩, ⟨(631990671124889 : ℚ) / 576460752303423488, (710597760886629 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts M0QuadraticTrace.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
