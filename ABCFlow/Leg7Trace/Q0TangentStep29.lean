/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState30
import ABCFlow.Leg7Data.Q0TangentState29
import ABCFlow.Leg7Trace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(7711486106913 : ℚ) / 1152921504606846976, (4400631140797 : ℚ) / 576460752303423488⟩, ⟨(-2466577244265 : ℚ) / 1152921504606846976, (-1941858988181 : ℚ) / 1152921504606846976⟩, ⟨(6343022172691 : ℚ) / 1152921504606846976, (7052566973479 : ℚ) / 1152921504606846976⟩], ![⟨(1355427475429 : ℚ) / 576460752303423488, (1364737520771 : ℚ) / 144115188075855872⟩, ⟨(-797485615623915 : ℚ) / 1152921504606846976, (-774187280566111 : ℚ) / 1152921504606846976⟩, ⟨(-46157538386081 : ℚ) / 72057594037927936, (-360070008117681 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg7Trace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
