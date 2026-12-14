/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState86
import ABCFlow.Leg7Data.Q2TangentState85
import ABCFlow.Leg7Trace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(78035749820239 : ℚ) / 1152921504606846976, (48861853757411 : ℚ) / 576460752303423488⟩, ⟨(-426477433890335 : ℚ) / 1152921504606846976, (-378059945109031 : ℚ) / 1152921504606846976⟩, ⟨(-30154102924915 : ℚ) / 72057594037927936, (-428919249836207 : ℚ) / 1152921504606846976⟩], ![⟨(93704611368263 : ℚ) / 576460752303423488, (265828520112043 : ℚ) / 1152921504606846976⟩, ⟨(-1633681767486955 : ℚ) / 1152921504606846976, (-733043480493647 : ℚ) / 576460752303423488⟩, ⟨(-767592278529269 : ℚ) / 576460752303423488, (-1325748497068961 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg7Trace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
