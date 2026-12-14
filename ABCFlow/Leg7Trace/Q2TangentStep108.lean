/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState109
import ABCFlow.Leg7Data.Q2TangentState108
import ABCFlow.Leg7Trace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-52515403419049 : ℚ) / 1152921504606846976, (-23423322104507 : ℚ) / 1152921504606846976⟩, ⟨(-276905468547839 : ℚ) / 576460752303423488, (-59140882174759 : ℚ) / 144115188075855872⟩, ⟨(-615138313995835 : ℚ) / 1152921504606846976, (-33284499921471 : ℚ) / 72057594037927936⟩], ![⟨(-14537594037797 : ℚ) / 288230376151711744, (49345632654277 : ℚ) / 1152921504606846976⟩, ⟨(-1995835185611347 : ℚ) / 1152921504606846976, (-1692948200477239 : ℚ) / 1152921504606846976⟩, ⟨(-2140972117282505 : ℚ) / 1152921504606846976, (-460799149201821 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg7Trace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
