/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState102
import ABCFlow.Leg7Data.Q0TangentState101
import ABCFlow.Leg7Trace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-129198118399321 : ℚ) / 576460752303423488, (-114962125854905 : ℚ) / 576460752303423488⟩, ⟨(-608295182268663 : ℚ) / 576460752303423488, (-553424885844337 : ℚ) / 576460752303423488⟩, ⟨(-1289527700104645 : ℚ) / 1152921504606846976, (-1181606507442799 : ℚ) / 1152921504606846976⟩], ![⟨(-407613774382953 : ℚ) / 576460752303423488, (-348066017447211 : ℚ) / 576460752303423488⟩, ⟨(-2152412484625169 : ℚ) / 576460752303423488, (-973642888538409 : ℚ) / 288230376151711744⟩, ⟨(-2213307229285559 : ℚ) / 576460752303423488, (-4027329981971769 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg7Trace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
