/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState129
import ABCFlow.Leg6Data.Q2TangentState128
import ABCFlow.Leg6Trace.Q2Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(-47322122286159 : ℚ) / 72057594037927936, (-336028470823947 : ℚ) / 576460752303423488⟩, ⟨(626217697649947 : ℚ) / 1152921504606846976, (43994283213509 : ℚ) / 72057594037927936⟩, ⟨(-28196398001225 : ℚ) / 72057594037927936, (-178067663376937 : ℚ) / 576460752303423488⟩], ![⟨(677354814486257 : ℚ) / 288230376151711744, (1572404755492077 : ℚ) / 576460752303423488⟩, ⟨(-890059483141173 : ℚ) / 288230376151711744, (-3133889098838131 : ℚ) / 1152921504606846976⟩, ⟨(136665927296239 : ℚ) / 72057594037927936, (2589080845412385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg6Trace.Q2.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
