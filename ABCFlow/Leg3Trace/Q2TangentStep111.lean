/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState112
import ABCFlow.Leg3Data.Q2TangentState111
import ABCFlow.Leg3Trace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(28138532983421 : ℚ) / 1152921504606846976, (44573705355855 : ℚ) / 1152921504606846976⟩, ⟨(-7822951460253 : ℚ) / 36028797018963968, (-52360722781637 : ℚ) / 288230376151711744⟩, ⟨(-157486366451709 : ℚ) / 576460752303423488, (-140820901903681 : ℚ) / 576460752303423488⟩], ![⟨(56154527063129 : ℚ) / 288230376151711744, (18369321556545 : ℚ) / 72057594037927936⟩, ⟨(-509358523052881 : ℚ) / 576460752303423488, (-837273060678111 : ℚ) / 1152921504606846976⟩, ⟨(-642766569794039 : ℚ) / 576460752303423488, (-1152527257372179 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg3Trace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
