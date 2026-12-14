/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState8
import ABCFlow.N0ReturnData.Q1TangentState7
import ABCFlow.N0ReturnTrace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-183081136375 : ℚ) / 576460752303423488, (-197628535777 : ℚ) / 1152921504606846976⟩, ⟨(-1857908185031 : ℚ) / 1152921504606846976, (-1722078272855 : ℚ) / 1152921504606846976⟩, ⟨(299257780609 : ℚ) / 288230376151711744, (1284483574215 : ℚ) / 1152921504606846976⟩], ![⟨(-83369907402947 : ℚ) / 288230376151711744, (-19433818239145 : ℚ) / 72057594037927936⟩, ⟨(-89332102552889 : ℚ) / 576460752303423488, (-138397442778335 : ℚ) / 1152921504606846976⟩, ⟨(-146420201243327 : ℚ) / 1152921504606846976, (-29910882181845 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.N0ReturnTrace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
