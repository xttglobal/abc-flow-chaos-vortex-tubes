/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState49
import ABCFlow.Leg2Data.Q0TangentState48
import ABCFlow.Leg2Trace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(61665934367179 : ℚ) / 576460752303423488, (72306053552819 : ℚ) / 576460752303423488⟩, ⟨(-106557258931541 : ℚ) / 1152921504606846976, (-11094197186359 : ℚ) / 144115188075855872⟩, ⟨(10991034547693 : ℚ) / 144115188075855872, (3253446333137 : ℚ) / 36028797018963968⟩], ![⟨(694999888922167 : ℚ) / 1152921504606846976, (822066441364933 : ℚ) / 1152921504606846976⟩, ⟨(-1129609597490767 : ℚ) / 1152921504606846976, (-130284782141125 : ℚ) / 144115188075855872⟩, ⟨(71767192024349 : ℚ) / 1152921504606846976, (101798862345669 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg2Trace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
