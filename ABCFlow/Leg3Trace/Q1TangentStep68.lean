/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState69
import ABCFlow.Leg3Data.Q1TangentState68
import ABCFlow.Leg3Trace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(356325355249373 : ℚ) / 1152921504606846976, (101550134316679 : ℚ) / 288230376151711744⟩, ⟨(-196227929267491 : ℚ) / 576460752303423488, (-172657869594655 : ℚ) / 576460752303423488⟩, ⟨(187157748856337 : ℚ) / 1152921504606846976, (241954335126639 : ℚ) / 1152921504606846976⟩], ![⟨(2047472562461195 : ℚ) / 1152921504606846976, (2387240211361009 : ℚ) / 1152921504606846976⟩, ⟨(-165584011771949 : ℚ) / 72057594037927936, (-2311167619948403 : ℚ) / 1152921504606846976⟩, ⟨(762060368101123 : ℚ) / 576460752303423488, (1853193513284131 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg3Trace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
