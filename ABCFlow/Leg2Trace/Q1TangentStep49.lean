/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState50
import ABCFlow.Leg2Data.Q1TangentState49
import ABCFlow.Leg2Trace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(564266526207 : ℚ) / 4503599627370496, (169307364067665 : ℚ) / 1152921504606846976⟩, ⟨(-63787748257385 : ℚ) / 576460752303423488, (-106403525162797 : ℚ) / 1152921504606846976⟩, ⟨(103971056352147 : ℚ) / 1152921504606846976, (123070154300237 : ℚ) / 1152921504606846976⟩], ![⟨(821523280063547 : ℚ) / 1152921504606846976, (970596223321153 : ℚ) / 1152921504606846976⟩, ⟨(-619248541298533 : ℚ) / 576460752303423488, (-564558513959159 : ℚ) / 576460752303423488⟩, ⟨(203132399018515 : ℚ) / 1152921504606846976, (354108688549677 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg2Trace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
