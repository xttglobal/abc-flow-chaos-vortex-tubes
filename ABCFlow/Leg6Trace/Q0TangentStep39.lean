/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState40
import ABCFlow.Leg6Data.Q0TangentState39
import ABCFlow.Leg6Trace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(16007114389655 : ℚ) / 1152921504606846976, (16274433519739 : ℚ) / 1152921504606846976⟩, ⟨(-27268060166391 : ℚ) / 1152921504606846976, (-25506592421765 : ℚ) / 1152921504606846976⟩, ⟨(48716172655 : ℚ) / 72057594037927936, (1587820801029 : ℚ) / 576460752303423488⟩], ![⟨(99190306691619 : ℚ) / 1152921504606846976, (132072273413041 : ℚ) / 1152921504606846976⟩, ⟨(183842754344725 : ℚ) / 576460752303423488, (454111181110089 : ℚ) / 1152921504606846976⟩, ⟨(709285203999665 : ℚ) / 1152921504606846976, (777098489109585 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg6Trace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
