/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState57
import ABCFlow.Leg3Data.Q1TangentState56
import ABCFlow.Leg3Trace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(385331133155367 : ℚ) / 1152921504606846976, (109409917714289 : ℚ) / 288230376151711744⟩, ⟨(-189007987486859 : ℚ) / 576460752303423488, (-40876840218533 : ℚ) / 144115188075855872⟩, ⟨(147347549198049 : ℚ) / 576460752303423488, (336604019053341 : ℚ) / 1152921504606846976⟩], ![⟨(2379354875218205 : ℚ) / 1152921504606846976, (1357318189339543 : ℚ) / 576460752303423488⟩, ⟨(-2781336590190699 : ℚ) / 1152921504606846976, (-307515655694639 : ℚ) / 144115188075855872⟩, ⟨(53780255320315 : ℚ) / 36028797018963968, (1018473490455337 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg3Trace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
