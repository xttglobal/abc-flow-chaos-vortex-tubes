/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState56
import ABCFlow.Leg2Data.Q2TangentState55
import ABCFlow.Leg2Trace.Q2Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(2815361723683 : ℚ) / 9007199254740992, (413111972941605 : ℚ) / 1152921504606846976⟩, ⟨(-350795646520747 : ℚ) / 1152921504606846976, (-300469782799897 : ℚ) / 1152921504606846976⟩, ⟨(17093251349745 : ℚ) / 72057594037927936, (315617280513289 : ℚ) / 1152921504606846976⟩], ![⟨(2110698403134181 : ℚ) / 1152921504606846976, (2431552061647611 : ℚ) / 1152921504606846976⟩, ⟨(-1254197764808691 : ℚ) / 576460752303423488, (-2209192368832101 : ℚ) / 1152921504606846976⟩, ⟨(1459158226105461 : ℚ) / 1152921504606846976, (1761199690743245 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg2Trace.Q2.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
