/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState39
import ABCFlow.N0ReturnData.Q1TangentState38
import ABCFlow.N0ReturnTrace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(28074769957031 : ℚ) / 1152921504606846976, (32635932326513 : ℚ) / 1152921504606846976⟩, ⟨(-8840289495573 : ℚ) / 576460752303423488, (-14534891440389 : ℚ) / 1152921504606846976⟩, ⟨(4851661313515 : ℚ) / 288230376151711744, (5604261817243 : ℚ) / 288230376151711744⟩], ![⟨(125730785086851 : ℚ) / 1152921504606846976, (151309584575339 : ℚ) / 1152921504606846976⟩, ⟨(-12581342692053 : ℚ) / 18014398509481984, (-801844136635455 : ℚ) / 1152921504606846976⟩, ⟨(-37897771363829 : ℚ) / 72057594037927936, (-35820761205135 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.N0ReturnTrace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
