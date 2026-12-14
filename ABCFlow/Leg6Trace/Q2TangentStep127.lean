/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState128
import ABCFlow.Leg6Data.Q2TangentState127
import ABCFlow.Leg6Trace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(-417660850673357 : ℚ) / 576460752303423488, (-93675720534377 : ℚ) / 144115188075855872⟩, ⟨(696649043371683 : ℚ) / 1152921504606846976, (774944569798295 : ℚ) / 1152921504606846976⟩, ⟨(-33712614169391 : ℚ) / 72057594037927936, (-222389134852011 : ℚ) / 576460752303423488⟩], ![⟨(773429616340725 : ℚ) / 288230376151711744, (3534228644270215 : ℚ) / 1152921504606846976⟩, ⟨(-3942668032259389 : ℚ) / 1152921504606846976, (-3512649982758019 : ℚ) / 1152921504606846976⟩, ⟨(2550980783674379 : ℚ) / 1152921504606846976, (2949648106830463 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg6Trace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
