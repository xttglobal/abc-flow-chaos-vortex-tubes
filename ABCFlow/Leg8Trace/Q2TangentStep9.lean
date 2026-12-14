/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState10
import ABCFlow.Leg8Data.Q2TangentState9
import ABCFlow.Leg8Trace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-2135563177 : ℚ) / 144115188075855872, (12135819865 : ℚ) / 72057594037927936⟩, ⟨(-417689241923 : ℚ) / 288230376151711744, (-743773599693 : ℚ) / 576460752303423488⟩, ⟨(87367619363 : ℚ) / 72057594037927936, (723980827677 : ℚ) / 576460752303423488⟩], ![⟨(-286469991878999 : ℚ) / 1152921504606846976, (-65047708145309 : ℚ) / 288230376151711744⟩, ⟨(-242106306342681 : ℚ) / 1152921504606846976, (-52154076094195 : ℚ) / 288230376151711744⟩, ⟨(-25457642855713 : ℚ) / 144115188075855872, (-174846938189463 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg8Trace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
