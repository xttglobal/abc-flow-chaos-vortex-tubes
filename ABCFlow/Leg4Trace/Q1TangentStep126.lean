/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState127
import ABCFlow.Leg4Data.Q1TangentState126
import ABCFlow.Leg4Trace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(57019305424445 : ℚ) / 144115188075855872, (538390004364777 : ℚ) / 1152921504606846976⟩, ⟨(159832588256913 : ℚ) / 576460752303423488, (401958490127849 : ℚ) / 1152921504606846976⟩, ⟨(-156162923989287 : ℚ) / 288230376151711744, (-543033460920701 : ℚ) / 1152921504606846976⟩], ![⟨(1851428417232205 : ℚ) / 1152921504606846976, (2221610793190365 : ℚ) / 1152921504606846976⟩, ⟨(345474704040455 : ℚ) / 288230376151711744, (1745480493015185 : ℚ) / 1152921504606846976⟩, ⟨(-2576026895546625 : ℚ) / 1152921504606846976, (-2191854207408207 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg4Trace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
