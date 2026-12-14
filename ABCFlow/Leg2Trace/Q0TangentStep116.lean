/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState117
import ABCFlow.Leg2Data.Q0TangentState116
import ABCFlow.Leg2Trace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(111885013072793 : ℚ) / 1152921504606846976, (33624626012969 : ℚ) / 288230376151711744⟩, ⟨(-21530172791919 : ℚ) / 288230376151711744, (-6203523714093 : ℚ) / 144115188075855872⟩, ⟨(-259670675561413 : ℚ) / 1152921504606846976, (-63295294963685 : ℚ) / 288230376151711744⟩], ![⟨(554153427820313 : ℚ) / 1152921504606846976, (661094401947283 : ℚ) / 1152921504606846976⟩, ⟨(-16840605472487 : ℚ) / 72057594037927936, (-12620562558289 : ℚ) / 144115188075855872⟩, ⟨(-276042086057745 : ℚ) / 288230376151711744, (-1046135948594001 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg2Trace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
