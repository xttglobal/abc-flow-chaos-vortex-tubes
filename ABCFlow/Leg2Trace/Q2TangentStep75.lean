/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState76
import ABCFlow.Leg2Data.Q2TangentState75
import ABCFlow.Leg2Trace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(174240904645851 : ℚ) / 1152921504606846976, (194674898720207 : ℚ) / 1152921504606846976⟩, ⟨(-209405212030509 : ℚ) / 1152921504606846976, (-196217972954229 : ℚ) / 1152921504606846976⟩, ⟨(-46734082794941 : ℚ) / 576460752303423488, (-58458497083059 : ℚ) / 1152921504606846976⟩], ![⟨(378169617966853 : ℚ) / 576460752303423488, (445633868453423 : ℚ) / 576460752303423488⟩, ⟨(-1194731238858411 : ℚ) / 1152921504606846976, (-1078568194914153 : ℚ) / 1152921504606846976⟩, ⟨(-21609572062813 : ℚ) / 576460752303423488, (69071735812963 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg2Trace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
