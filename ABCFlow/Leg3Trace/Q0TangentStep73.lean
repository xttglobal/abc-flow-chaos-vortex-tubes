/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState74
import ABCFlow.Leg3Data.Q0TangentState73
import ABCFlow.Leg3Trace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(199765665518867 : ℚ) / 1152921504606846976, (113493249595781 : ℚ) / 576460752303423488⟩, ⟨(-228279426908385 : ℚ) / 1152921504606846976, (-51258521710261 : ℚ) / 288230376151711744⟩, ⟨(-21994077542501 : ℚ) / 1152921504606846976, (16839270080853 : ℚ) / 1152921504606846976⟩], ![⟨(988305243745131 : ℚ) / 1152921504606846976, (1175659384892085 : ℚ) / 1152921504606846976⟩, ⟨(-360951247214203 : ℚ) / 288230376151711744, (-78855042713449 : ℚ) / 72057594037927936⟩, ⟨(39351107173589 : ℚ) / 144115188075855872, (67037233536627 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg3Trace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
