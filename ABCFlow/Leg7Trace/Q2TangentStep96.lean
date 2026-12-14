/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState97
import ABCFlow.Leg7Data.Q2TangentState96
import ABCFlow.Leg7Trace.Q2Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-34388824321037 : ℚ) / 144115188075855872, (-121103479020907 : ℚ) / 576460752303423488⟩, ⟨(-686669876900471 : ℚ) / 576460752303423488, (-321472266162773 : ℚ) / 288230376151711744⟩, ⟨(-1418847614637079 : ℚ) / 1152921504606846976, (-331974308345897 : ℚ) / 288230376151711744⟩], ![⟨(-237563224671271 : ℚ) / 288230376151711744, (-211506586259103 : ℚ) / 288230376151711744⟩, ⟨(-4900415472050765 : ℚ) / 1152921504606846976, (-4565866780272013 : ℚ) / 1152921504606846976⟩, ⟨(-4903297157041867 : ℚ) / 1152921504606846976, (-4547275742365533 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg7Trace.Q2.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
