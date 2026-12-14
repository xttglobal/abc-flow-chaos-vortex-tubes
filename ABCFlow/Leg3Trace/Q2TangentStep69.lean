/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState70
import ABCFlow.Leg3Data.Q2TangentState69
import ABCFlow.Leg3Trace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(315818536343819 : ℚ) / 1152921504606846976, (362525554139549 : ℚ) / 1152921504606846976⟩, ⟨(-87834103674481 : ℚ) / 288230376151711744, (-4795640304929 : ℚ) / 18014398509481984⟩, ⟨(34647236823047 : ℚ) / 288230376151711744, (191700569264531 : ℚ) / 1152921504606846976⟩], ![⟨(890266882176829 : ℚ) / 576460752303423488, (2099394203674957 : ℚ) / 1152921504606846976⟩, ⟨(-590414459053311 : ℚ) / 288230376151711744, (-1020498093240729 : ℚ) / 576460752303423488⟩, ⟨(619712934268495 : ℚ) / 576460752303423488, (779425855859559 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg3Trace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
