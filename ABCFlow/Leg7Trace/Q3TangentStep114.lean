/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState115
import ABCFlow.Leg7Data.Q3TangentState114
import ABCFlow.Leg7Trace.Q3Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(73737195227535 : ℚ) / 1152921504606846976, (94958238740297 : ℚ) / 1152921504606846976⟩, ⟨(-58142775751295 : ℚ) / 288230376151711744, (-185985336769079 : ℚ) / 1152921504606846976⟩, ⟨(-345494064177379 : ℚ) / 1152921504606846976, (-158699083563471 : ℚ) / 576460752303423488⟩], ![⟨(97091489943857 : ℚ) / 288230376151711744, (474622746932513 : ℚ) / 1152921504606846976⟩, ⟨(-816778366513841 : ℚ) / 1152921504606846976, (-627695940477297 : ℚ) / 1152921504606846976⟩, ⟨(-1264287340984817 : ℚ) / 1152921504606846976, (-583094898710111 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg7Trace.Q3.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
