/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState109
import ABCFlow.Leg4Data.Q0TangentState108
import ABCFlow.Leg4Trace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-7561146764103 : ℚ) / 144115188075855872, (-16829983641451 : ℚ) / 576460752303423488⟩, ⟨(-549319957347193 : ℚ) / 1152921504606846976, (-470579819355403 : ℚ) / 1152921504606846976⟩, ⟨(-606828499418631 : ℚ) / 1152921504606846976, (-131587838666439 : ℚ) / 288230376151711744⟩], ![⟨(-110200277503535 : ℚ) / 1152921504606846976, (-14037322247989 : ℚ) / 1152921504606846976⟩, ⟨(-475786403837255 : ℚ) / 288230376151711744, (-25278257453151 : ℚ) / 18014398509481984⟩, ⟨(-2043640174918499 : ℚ) / 1152921504606846976, (-1760880993455213 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg4Trace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
