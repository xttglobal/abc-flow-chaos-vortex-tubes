/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState37
import ABCFlow.Leg3Data.Q1TangentState36
import ABCFlow.Leg3Trace.Q1Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(4525698015581 : ℚ) / 288230376151711744, (20977829896565 : ℚ) / 1152921504606846976⟩, ⟨(-10342045747935 : ℚ) / 1152921504606846976, (-1056299014423 : ℚ) / 144115188075855872⟩, ⟨(12784863613831 : ℚ) / 1152921504606846976, (7319005656419 : ℚ) / 576460752303423488⟩], ![⟨(83465221365291 : ℚ) / 1152921504606846976, (102074973098829 : ℚ) / 1152921504606846976⟩, ⟨(-199785194982207 : ℚ) / 288230376151711744, (-794920895333579 : ℚ) / 1152921504606846976⟩, ⟨(-327961692157553 : ℚ) / 576460752303423488, (-79269420242969 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg3Trace.Q1.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
