/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState70
import ABCFlow.Leg2Data.Q2TangentState69
import ABCFlow.Leg2Trace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(164825562951523 : ℚ) / 576460752303423488, (94630158065967 : ℚ) / 288230376151711744⟩, ⟨(-22919272087705 : ℚ) / 72057594037927936, (-320237873037795 : ℚ) / 1152921504606846976⟩, ⟨(140333409115379 : ℚ) / 1152921504606846976, (196144587058123 : ℚ) / 1152921504606846976⟩], ![⟨(109841831420085 : ℚ) / 72057594037927936, (2073888603699619 : ℚ) / 1152921504606846976⟩, ⟨(-584333978379333 : ℚ) / 288230376151711744, (-2018938284245027 : ℚ) / 1152921504606846976⟩, ⟨(302223320975531 : ℚ) / 288230376151711744, (763466625957389 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg2Trace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
