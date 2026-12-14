/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState13
import ABCFlow.Leg8Data.Q2TangentState12
import ABCFlow.Leg8Trace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(156374545701 : ℚ) / 288230376151711744, (422416077299 : ℚ) / 576460752303423488⟩, ⟨(-284799594795 : ℚ) / 288230376151711744, (-240435488055 : ℚ) / 288230376151711744⟩, ⟨(778058583313 : ℚ) / 576460752303423488, (102171695249 : ℚ) / 72057594037927936⟩], ![⟨(-210633280426083 : ℚ) / 1152921504606846976, (-46395431919101 : ℚ) / 288230376151711744⟩, ⟨(-324625439182739 : ℚ) / 1152921504606846976, (-148485023321977 : ℚ) / 576460752303423488⟩, ⟨(-36133835358207 : ℚ) / 144115188075855872, (-260497061878379 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg8Trace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
