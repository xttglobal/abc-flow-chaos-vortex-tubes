/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState27
import ABCFlow.Leg6Data.Q0TangentState26
import ABCFlow.Leg6Trace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(-975863493917 : ℚ) / 144115188075855872, (-5040313233677 : ℚ) / 1152921504606846976⟩, ⟨(-39228323961395 : ℚ) / 1152921504606846976, (-36986104264321 : ℚ) / 1152921504606846976⟩, ⟨(-4259345827049 : ℚ) / 288230376151711744, (-7408992005941 : ℚ) / 576460752303423488⟩], ![⟨(-4864069495625 : ℚ) / 18014398509481984, (-297122432215293 : ℚ) / 1152921504606846976⟩, ⟨(55692459385385 : ℚ) / 72057594037927936, (493716536937345 : ℚ) / 576460752303423488⟩, ⟨(1104327432690701 : ℚ) / 1152921504606846976, (1208608838584729 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg6Trace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
