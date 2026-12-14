/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState34
import ABCFlow.Leg3Data.Q1TangentState33
import ABCFlow.Leg3Trace.Q1Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(2942812060987 : ℚ) / 288230376151711744, (848020863595 : ℚ) / 72057594037927936⟩, ⟨(-5586199596907 : ℚ) / 1152921504606846976, (-2251357832235 : ℚ) / 576460752303423488⟩, ⟨(8761732111111 : ℚ) / 1152921504606846976, (9898611842513 : ℚ) / 1152921504606846976⟩], ![⟨(5194827243771 : ℚ) / 144115188075855872, (53996178712735 : ℚ) / 1152921504606846976⟩, ⟨(-788750706069113 : ℚ) / 1152921504606846976, (-389507252179589 : ℚ) / 576460752303423488⟩, ⟨(-43089070631115 : ℚ) / 72057594037927936, (-341323245441057 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg3Trace.Q1.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
