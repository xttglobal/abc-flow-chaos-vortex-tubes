/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState72
import ABCFlow.Leg8Data.Q0TangentState71
import ABCFlow.Leg8Trace.Q0Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(302068433006415 : ℚ) / 1152921504606846976, (173517373169353 : ℚ) / 576460752303423488⟩, ⟨(-84876671011223 : ℚ) / 288230376151711744, (-297620695433437 : ℚ) / 1152921504606846976⟩, ⟨(60375255919741 : ℚ) / 1152921504606846976, (116584994833277 : ℚ) / 1152921504606846976⟩], ![⟨(83149841940893 : ℚ) / 72057594037927936, (1585432896377621 : ℚ) / 1152921504606846976⟩, ⟨(-925014894379897 : ℚ) / 576460752303423488, (-1593482412712545 : ℚ) / 1152921504606846976⟩, ⟨(181693279716445 : ℚ) / 288230376151711744, (1001672751230287 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg8Trace.Q0.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
