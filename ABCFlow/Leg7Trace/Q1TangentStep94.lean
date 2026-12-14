/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState95
import ABCFlow.Leg7Data.Q1TangentState94
import ABCFlow.Leg7Trace.Q1Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-218243042788001 : ℚ) / 1152921504606846976, (-22151321292465 : ℚ) / 144115188075855872⟩, ⟨(-1231476989524625 : ℚ) / 1152921504606846976, (-1118547800827311 : ℚ) / 1152921504606846976⟩, ⟨(-1267664995308363 : ℚ) / 1152921504606846976, (-1156724295066043 : ℚ) / 1152921504606846976⟩], ![⟨(-391820550289491 : ℚ) / 576460752303423488, (-650677843188699 : ℚ) / 1152921504606846976⟩, ⟨(-274208352077199 : ℚ) / 72057594037927936, (-3969417094962641 : ℚ) / 1152921504606846976⟩, ⟨(-4341100037357361 : ℚ) / 1152921504606846976, (-3919612744430029 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg7Trace.Q1.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
