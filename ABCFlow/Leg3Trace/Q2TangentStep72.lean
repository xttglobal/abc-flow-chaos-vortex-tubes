/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState73
import ABCFlow.Leg3Data.Q2TangentState72
import ABCFlow.Leg3Trace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(111299239989065 : ℚ) / 576460752303423488, (127312541375375 : ℚ) / 576460752303423488⟩, ⟨(-125885076285679 : ℚ) / 576460752303423488, (-222845602412145 : ℚ) / 1152921504606846976⟩, ⟨(6781022142351 : ℚ) / 576460752303423488, (14012770938639 : ℚ) / 288230376151711744⟩], ![⟨(574922369191363 : ℚ) / 576460752303423488, (1370285449237635 : ℚ) / 1152921504606846976⟩, ⟨(-1632658413844147 : ℚ) / 1152921504606846976, (-706687951032071 : ℚ) / 576460752303423488⟩, ⟨(513776683356747 : ℚ) / 1152921504606846976, (380950374243863 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg3Trace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
