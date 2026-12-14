/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState84
import ABCFlow.Leg7Data.Q1TangentState83
import ABCFlow.Leg7Trace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(113010339947417 : ℚ) / 1152921504606846976, (128751763343109 : ℚ) / 1152921504606846976⟩, ⟨(-10605549860383 : ℚ) / 36028797018963968, (-1197609650685 : ℚ) / 4503599627370496⟩, ⟨(-382105038591189 : ℚ) / 1152921504606846976, (-337531513589159 : ℚ) / 1152921504606846976⟩], ![⟨(161541695311343 : ℚ) / 576460752303423488, (394173361366515 : ℚ) / 1152921504606846976⟩, ⟨(-1348269168606463 : ℚ) / 1152921504606846976, (-310733141239275 : ℚ) / 288230376151711744⟩, ⟨(-1153050799016803 : ℚ) / 1152921504606846976, (-243745293182665 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg7Trace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
