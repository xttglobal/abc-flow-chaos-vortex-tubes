/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState92
import ABCFlow.Leg6Data.Q1TangentState91
import ABCFlow.Leg6Trace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-2321243884481 : ℚ) / 144115188075855872, (-17026794014835 : ℚ) / 1152921504606846976⟩, ⟨(-1881843451897 : ℚ) / 36028797018963968, (-59475338607827 : ℚ) / 1152921504606846976⟩, ⟨(-36563601410455 : ℚ) / 576460752303423488, (-35198960001883 : ℚ) / 576460752303423488⟩], ![⟨(13498981638931 : ℚ) / 576460752303423488, (39028392914025 : ℚ) / 1152921504606846976⟩, ⟨(-1035252058435573 : ℚ) / 1152921504606846976, (-31731513431349 : ℚ) / 36028797018963968⟩, ⟨(-939995587277145 : ℚ) / 1152921504606846976, (-459343697577781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg6Trace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
