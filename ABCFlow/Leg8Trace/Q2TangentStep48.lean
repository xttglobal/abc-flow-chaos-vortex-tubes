/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState49
import ABCFlow.Leg8Data.Q2TangentState48
import ABCFlow.Leg8Trace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(139944246661199 : ℚ) / 1152921504606846976, (164094393596395 : ℚ) / 1152921504606846976⟩, ⟨(-120598966711619 : ℚ) / 1152921504606846976, (-100439308845561 : ℚ) / 1152921504606846976⟩, ⟨(99613474355639 : ℚ) / 1152921504606846976, (7371937104743 : ℚ) / 72057594037927936⟩], ![⟨(694412314002015 : ℚ) / 1152921504606846976, (821445708691333 : ℚ) / 1152921504606846976⟩, ⟨(-1135319869961463 : ℚ) / 1152921504606846976, (-524284722509993 : ℚ) / 576460752303423488⟩, ⟨(15396803290109 : ℚ) / 288230376151711744, (193482676589539 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg8Trace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
