/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState43
import ABCFlow.N0ReturnData.Q1TangentState42
import ABCFlow.N0ReturnTrace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(51585029915431 : ℚ) / 1152921504606846976, (30138313186655 : ℚ) / 576460752303423488⟩, ⟨(-37831455360417 : ℚ) / 1152921504606846976, (-7831924815383 : ℚ) / 288230376151711744⟩, ⟨(17652970004457 : ℚ) / 576460752303423488, (41395440300207 : ℚ) / 1152921504606846976⟩], ![⟨(127358919258313 : ℚ) / 576460752303423488, (151450417192079 : ℚ) / 576460752303423488⟩, ⟨(-838597750590887 : ℚ) / 1152921504606846976, (-51452785326747 : ℚ) / 72057594037927936⟩, ⟨(-109330896281147 : ℚ) / 288230376151711744, (-377067594902255 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.N0ReturnTrace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
