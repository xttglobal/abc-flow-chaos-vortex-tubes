/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState18
import ABCFlow.Leg3Data.Q0TangentState17
import ABCFlow.Leg3Trace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(362840142519 : ℚ) / 288230376151711744, (1669844905675 : ℚ) / 1152921504606846976⟩, ⟨(-201227974603 : ℚ) / 576460752303423488, (-327664328365 : ℚ) / 1152921504606846976⟩, ⟨(1767653958467 : ℚ) / 1152921504606846976, (240714870995 : ℚ) / 144115188075855872⟩], ![⟨(-56333485394745 : ℚ) / 576460752303423488, (-24167643316061 : ℚ) / 288230376151711744⟩, ⟨(-229253404599483 : ℚ) / 576460752303423488, (-431142883689707 : ℚ) / 1152921504606846976⟩, ⟨(-106346995701205 : ℚ) / 288230376151711744, (-397994633649701 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg3Trace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
