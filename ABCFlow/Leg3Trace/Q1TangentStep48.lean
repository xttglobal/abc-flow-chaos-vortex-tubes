/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState49
import ABCFlow.Leg3Data.Q1TangentState48
import ABCFlow.Leg3Trace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(114805804166381 : ℚ) / 1152921504606846976, (134629109892995 : ℚ) / 1152921504606846976⟩, ⟨(-49571178892525 : ℚ) / 576460752303423488, (-82571473260399 : ℚ) / 1152921504606846976⟩, ⟨(40944633793007 : ℚ) / 576460752303423488, (96975771826009 : ℚ) / 1152921504606846976⟩], ![⟨(683531797410647 : ℚ) / 1152921504606846976, (808632473512617 : ℚ) / 1152921504606846976⟩, ⟨(-1118751072847989 : ℚ) / 1152921504606846976, (-1033298942466979 : ℚ) / 1152921504606846976⟩, ⟨(31163817840147 : ℚ) / 576460752303423488, (12035358384927 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg3Trace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
