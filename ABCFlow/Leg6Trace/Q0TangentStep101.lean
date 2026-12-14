/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState102
import ABCFlow.Leg6Data.Q0TangentState101
import ABCFlow.Leg6Trace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-67503278646307 : ℚ) / 1152921504606846976, (-14502821003349 : ℚ) / 288230376151711744⟩, ⟨(-6621278608695 : ℚ) / 288230376151711744, (-8939671175953 : ℚ) / 576460752303423488⟩, ⟨(-49927940552767 : ℚ) / 576460752303423488, (-5960920846203 : ℚ) / 72057594037927936⟩], ![⟨(111155413450385 : ℚ) / 576460752303423488, (264311981280775 : ℚ) / 1152921504606846976⟩, ⟨(-1087816368384887 : ℚ) / 1152921504606846976, (-1079899848011981 : ℚ) / 1152921504606846976⟩, ⟨(-767157206945727 : ℚ) / 1152921504606846976, (-354030815785551 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg6Trace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
