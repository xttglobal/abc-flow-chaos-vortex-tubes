/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState115
import ABCFlow.Leg2Data.Q0TangentState114
import ABCFlow.Leg2Trace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(19536646210295 : ℚ) / 288230376151711744, (48280856019421 : ℚ) / 576460752303423488⟩, ⟨(-151079432234421 : ℚ) / 1152921504606846976, (-7194180792767 : ℚ) / 72057594037927936⟩, ⟨(-268234325112181 : ℚ) / 1152921504606846976, (-31569600945203 : ℚ) / 144115188075855872⟩], ![⟨(413995671134561 : ℚ) / 1152921504606846976, (124216040420737 : ℚ) / 288230376151711744⟩, ⟨(-136980186179095 : ℚ) / 288230376151711744, (-388904708803275 : ℚ) / 1152921504606846976⟩, ⟨(-269607680937019 : ℚ) / 288230376151711744, (-512065362866593 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg2Trace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
