/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState110
import ABCFlow.Leg4Data.Q2TangentState109
import ABCFlow.Leg4Trace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-37390086220629 : ℚ) / 1152921504606846976, (-3124930333307 : ℚ) / 288230376151711744⟩, ⟨(-241931853115903 : ℚ) / 576460752303423488, (-413044035779151 : ℚ) / 1152921504606846976⟩, ⟨(-135406577762939 : ℚ) / 288230376151711744, (-235290450790677 : ℚ) / 576460752303423488⟩], ![⟨(-8020409600237 : ℚ) / 288230376151711744, (57257616553165 : ℚ) / 1152921504606846976⟩, ⟨(-1693482159364599 : ℚ) / 1152921504606846976, (-1432999183373931 : ℚ) / 1152921504606846976⟩, ⟨(-1847179035062185 : ℚ) / 1152921504606846976, (-797834013034041 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg4Trace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
