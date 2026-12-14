/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState22
import ABCFlow.Leg7Data.Q3TangentState21
import ABCFlow.Leg7Trace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(1414971813035 : ℚ) / 576460752303423488, (3200980638973 : ℚ) / 1152921504606846976⟩, ⟨(-201598614981 : ℚ) / 576460752303423488, (-185214969011 : ℚ) / 576460752303423488⟩, ⟨(2884274363465 : ℚ) / 1152921504606846976, (3170627035289 : ℚ) / 1152921504606846976⟩], ![⟨(-62238620092985 : ℚ) / 1152921504606846976, (-12927457864269 : ℚ) / 288230376151711744⟩, ⟨(-586537289062579 : ℚ) / 1152921504606846976, (-34752002579761 : ℚ) / 72057594037927936⟩, ⟨(-138769395648621 : ℚ) / 288230376151711744, (-263025688612495 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg7Trace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
