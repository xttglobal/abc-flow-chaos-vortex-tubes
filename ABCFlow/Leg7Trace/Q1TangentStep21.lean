/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState22
import ABCFlow.Leg7Data.Q1TangentState21
import ABCFlow.Leg7Trace.Q1Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(88464114223 : ℚ) / 36028797018963968, (1601054077433 : ℚ) / 576460752303423488⟩, ⟨(-201620509137 : ℚ) / 576460752303423488, (-185167228481 : ℚ) / 576460752303423488⟩, ⟨(2885370770873 : ℚ) / 1152921504606846976, (1585929734663 : ℚ) / 576460752303423488⟩], ![⟨(-62333785976399 : ℚ) / 1152921504606846976, (-12953453735487 : ℚ) / 288230376151711744⟩, ⟨(-146560220003081 : ℚ) / 288230376151711744, (-555780679939069 : ℚ) / 1152921504606846976⟩, ⟨(-277404345372633 : ℚ) / 576460752303423488, (-262906098055381 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg7Trace.Q1.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
