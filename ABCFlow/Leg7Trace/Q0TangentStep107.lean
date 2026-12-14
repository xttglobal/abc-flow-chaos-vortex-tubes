/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState108
import ABCFlow.Leg7Data.Q0TangentState107
import ABCFlow.Leg7Trace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-39546854405251 : ℚ) / 576460752303423488, (-47698198562677 : ℚ) / 1152921504606846976⟩, ⟨(-2450648630233 : ℚ) / 4503599627370496, (-537676201874645 : ℚ) / 1152921504606846976⟩, ⟨(-689992891005373 : ℚ) / 1152921504606846976, (-298462510311319 : ℚ) / 576460752303423488⟩], ![⟨(-75240234109383 : ℚ) / 576460752303423488, (-17226439488779 : ℚ) / 576460752303423488⟩, ⟨(-69963305106437 : ℚ) / 36028797018963968, (-953446805891903 : ℚ) / 576460752303423488⟩, ⟨(-2374371252477545 : ℚ) / 1152921504606846976, (-255114808278397 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg7Trace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
