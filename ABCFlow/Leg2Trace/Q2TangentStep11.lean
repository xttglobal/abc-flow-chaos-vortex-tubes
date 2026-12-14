/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState12
import ABCFlow.Leg2Data.Q2TangentState11
import ABCFlow.Leg2Trace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(44678583229 : ℚ) / 144115188075855872, (274266217783 : ℚ) / 576460752303423488⟩, ⟨(-286528824929 : ℚ) / 288230376151711744, (-123085047275 : ℚ) / 144115188075855872⟩, ⟨(655096324597 : ℚ) / 576460752303423488, (682283007645 : ℚ) / 576460752303423488⟩], ![⟨(-14717724416407 : ℚ) / 72057594037927936, (-104689176629667 : ℚ) / 576460752303423488⟩, ⟨(-149054756908649 : ℚ) / 576460752303423488, (-269273752920793 : ℚ) / 1152921504606846976⟩, ⟨(-129973233001603 : ℚ) / 576460752303423488, (-115575503912053 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg2Trace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
