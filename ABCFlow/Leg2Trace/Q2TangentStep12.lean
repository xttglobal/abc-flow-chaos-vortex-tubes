/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState13
import ABCFlow.Leg2Data.Q2TangentState12
import ABCFlow.Leg2Trace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(274085795319 : ℚ) / 576460752303423488, (740175264387 : ℚ) / 1152921504606846976⟩, ⟨(-994343451307 : ℚ) / 1152921504606846976, (-209697200243 : ℚ) / 288230376151711744⟩, ⟨(170529575955 : ℚ) / 144115188075855872, (1433386371421 : ℚ) / 1152921504606846976⟩], ![⟨(-210838499434871 : ℚ) / 1152921504606846976, (-185761453722947 : ℚ) / 1152921504606846976⟩, ⟨(-324681212826483 : ℚ) / 1152921504606846976, (-148556309061507 : ℚ) / 576460752303423488⟩, ⟨(-288130544439445 : ℚ) / 1152921504606846976, (-259581289694885 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg2Trace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
