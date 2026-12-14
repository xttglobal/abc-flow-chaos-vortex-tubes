/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState51
import ABCFlow.Leg7Data.Q1TangentState50
import ABCFlow.Leg7Trace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(173182653403077 : ℚ) / 1152921504606846976, (101504433971893 : ℚ) / 576460752303423488⟩, ⟨(-152812583205343 : ℚ) / 1152921504606846976, (-3983276547401 : ℚ) / 36028797018963968⟩, ⟨(124186101852405 : ℚ) / 1152921504606846976, (73537702384661 : ℚ) / 576460752303423488⟩], ![⟨(896013300063533 : ℚ) / 1152921504606846976, (264728724269769 : ℚ) / 288230376151711744⟩, ⟨(-1355117078123089 : ℚ) / 1152921504606846976, (-618010767951701 : ℚ) / 576460752303423488⟩, ⟨(105015194895451 : ℚ) / 576460752303423488, (374840346057667 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg7Trace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
