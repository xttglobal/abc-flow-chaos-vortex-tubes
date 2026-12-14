/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState38
import ABCFlow.Leg7Data.Q1TangentState37
import ABCFlow.Leg7Trace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(2918656447153 : ℚ) / 144115188075855872, (6763388197533 : ℚ) / 288230376151711744⟩, ⟨(-13527765749581 : ℚ) / 1152921504606846976, (-11091858576829 : ℚ) / 1152921504606846976⟩, ⟨(16246850141167 : ℚ) / 1152921504606846976, (4656014301973 : ℚ) / 288230376151711744⟩], ![⟨(48147160771665 : ℚ) / 576460752303423488, (116716927390267 : ℚ) / 1152921504606846976⟩, ⟨(-439285276704085 : ℚ) / 576460752303423488, (-873046016395517 : ℚ) / 1152921504606846976⟩, ⟨(-360937822766245 : ℚ) / 576460752303423488, (-87288165632283 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg7Trace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
