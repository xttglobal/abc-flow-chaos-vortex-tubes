/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState96
import ABCFlow.Leg7Data.Q1TangentState95
import ABCFlow.Leg7Trace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-62677259310651 : ℚ) / 288230376151711744, (-106189063096727 : ℚ) / 576460752303423488⟩, ⟨(-328995186508645 : ℚ) / 288230376151711744, (-605520384911969 : ℚ) / 576460752303423488⟩, ⟨(-1355470738266181 : ℚ) / 1152921504606846976, (-1249910487048837 : ℚ) / 1152921504606846976⟩], ![⟨(-879077656765867 : ℚ) / 1152921504606846976, (-378129284038771 : ℚ) / 576460752303423488⟩, ⟨(-4679930056726619 : ℚ) / 1152921504606846976, (-267973376190241 : ℚ) / 72057594037927936⟩, ⟨(-4653631702328733 : ℚ) / 1152921504606846976, (-4249335595906037 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg7Trace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
