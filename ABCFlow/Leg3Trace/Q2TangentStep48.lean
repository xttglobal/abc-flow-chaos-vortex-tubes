/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState49
import ABCFlow.Leg3Data.Q2TangentState48
import ABCFlow.Leg3Trace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(57374224915655 : ℚ) / 576460752303423488, (67281062815127 : ℚ) / 576460752303423488⟩, ⟨(-99075003111277 : ℚ) / 1152921504606846976, (-10314345326663 : ℚ) / 144115188075855872⟩, ⟨(81840122805107 : ℚ) / 1152921504606846976, (48458947883555 : ℚ) / 576460752303423488⟩], ![⟨(684993251338097 : ℚ) / 1152921504606846976, (202586172451383 : ℚ) / 288230376151711744⟩, ⟨(-1120414425082169 : ℚ) / 1152921504606846976, (-64674552410421 : ℚ) / 72057594037927936⟩, ⟨(7838058138853 : ℚ) / 144115188075855872, (193138052101983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg3Trace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
