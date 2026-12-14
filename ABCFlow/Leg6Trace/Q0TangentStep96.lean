/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState97
import ABCFlow.Leg6Data.Q0TangentState96
import ABCFlow.Leg6Trace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-33143746296011 : ℚ) / 1152921504606846976, (-14496242145343 : ℚ) / 576460752303423488⟩, ⟨(-26063076791103 : ℚ) / 576460752303423488, (-48570000221215 : ℚ) / 1152921504606846976⟩, ⟨(-41965987447061 : ℚ) / 576460752303423488, (-40844534527391 : ℚ) / 576460752303423488⟩], ![⟨(47336552823701 : ℚ) / 576460752303423488, (28577555460773 : ℚ) / 288230376151711744⟩, ⟨(-1076469681800587 : ℚ) / 1152921504606846976, (-1068334441493141 : ℚ) / 1152921504606846976⟩, ⟨(-931074885352277 : ℚ) / 1152921504606846976, (-911062681987531 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg6Trace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
