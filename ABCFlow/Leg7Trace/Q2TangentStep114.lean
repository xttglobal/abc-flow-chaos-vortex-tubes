/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState115
import ABCFlow.Leg7Data.Q2TangentState114
import ABCFlow.Leg7Trace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(36926406231309 : ℚ) / 576460752303423488, (23763305586041 : ℚ) / 288230376151711744⟩, ⟨(-28986881360795 : ℚ) / 144115188075855872, (-185397532011841 : ℚ) / 1152921504606846976⟩, ⟨(-86232707593163 : ℚ) / 288230376151711744, (-39619370586905 : ℚ) / 144115188075855872⟩], ![⟨(96873065063037 : ℚ) / 288230376151711744, (473346040403875 : ℚ) / 1152921504606846976⟩, ⟨(-810449204748709 : ℚ) / 1152921504606846976, (-622463468863715 : ℚ) / 1152921504606846976⟩, ⟨(-314213822256033 : ℚ) / 288230376151711744, (-579842520186759 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg7Trace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
