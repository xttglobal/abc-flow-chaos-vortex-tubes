/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState49
import ABCFlow.Leg3Data.Q0TangentState48
import ABCFlow.Leg3Trace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(114863145216867 : ℚ) / 1152921504606846976, (33674019416573 : ℚ) / 288230376151711744⟩, ⟨(-12401211890679 : ℚ) / 144115188075855872, (-41314085457283 : ℚ) / 576460752303423488⟩, ⟨(10242302003445 : ℚ) / 144115188075855872, (97033651518455 : ℚ) / 1152921504606846976⟩], ![⟨(170517380057013 : ℚ) / 288230376151711744, (806919272523993 : ℚ) / 1152921504606846976⟩, ⟨(-279271774985881 : ℚ) / 288230376151711744, (-64487793844045 : ℚ) / 72057594037927936⟩, ⟨(3871802042843 : ℚ) / 72057594037927936, (95995630159873 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg3Trace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
