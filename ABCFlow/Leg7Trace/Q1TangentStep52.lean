/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState53
import ABCFlow.Leg7Data.Q1TangentState52
import ABCFlow.Leg7Trace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(1854873478395 : ℚ) / 9007199254740992, (138816547907083 : ℚ) / 576460752303423488⟩, ⟨(-54505361684219 : ℚ) / 288230376151711744, (-91290730504043 : ℚ) / 576460752303423488⟩, ⟨(173705017723745 : ℚ) / 1152921504606846976, (205126188217549 : ℚ) / 1152921504606846976⟩], ![⟨(19400020870193 : ℚ) / 18014398509481984, (1462149332910757 : ℚ) / 1152921504606846976⟩, ⟨(-836978712163639 : ℚ) / 576460752303423488, (-747635806478277 : ℚ) / 576460752303423488⟩, ⟨(279627339770443 : ℚ) / 576460752303423488, (774167542227557 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg7Trace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
