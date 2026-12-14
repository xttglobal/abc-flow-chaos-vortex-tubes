/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState60
import ABCFlow.Leg7Data.Q0TangentState59
import ABCFlow.Leg7Trace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(312523072969079 : ℚ) / 576460752303423488, (693286980297389 : ℚ) / 1152921504606846976⟩, ⟨(-308837125124635 : ℚ) / 576460752303423488, (-274714926032871 : ℚ) / 576460752303423488⟩, ⟨(60114375254943 : ℚ) / 144115188075855872, (8366247132231 : ℚ) / 18014398509481984⟩], ![⟨(3329553246588707 : ℚ) / 1152921504606846976, (14484564663703 : ℚ) / 4503599627370496⟩, ⟨(-1889184744443979 : ℚ) / 576460752303423488, (-3404852725097917 : ℚ) / 1152921504606846976⟩, ⟨(2560485735935983 : ℚ) / 1152921504606846976, (1458712942972931 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg7Trace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
