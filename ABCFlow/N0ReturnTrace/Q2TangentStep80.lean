/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState81
import ABCFlow.N0ReturnData.Q2TangentState80
import ABCFlow.N0ReturnTrace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(30973224889269 : ℚ) / 288230376151711744, (136284587692843 : ℚ) / 1152921504606846976⟩, ⟨(-62303654450671 : ℚ) / 288230376151711744, (-231449339832711 : ℚ) / 1152921504606846976⟩, ⟨(-265260113994395 : ℚ) / 1152921504606846976, (-230582418453281 : ℚ) / 1152921504606846976⟩], ![⟨(25120242554433 : ℚ) / 72057594037927936, (235346562926195 : ℚ) / 576460752303423488⟩, ⟨(-133302189811037 : ℚ) / 144115188075855872, (-509967294592157 : ℚ) / 576460752303423488⟩, ⟨(-376945611653821 : ℚ) / 576460752303423488, (-608407063214761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.N0ReturnTrace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
