/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState119
import ABCFlow.Leg8Data.Q0TangentState118
import ABCFlow.Leg8Trace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(21785821454003 : ℚ) / 144115188075855872, (104216209299555 : ℚ) / 576460752303423488⟩, ⟨(-12506750342599 : ℚ) / 576460752303423488, (21352723572233 : ℚ) / 1152921504606846976⟩, ⟨(-40831227284957 : ℚ) / 144115188075855872, (-152072017250795 : ℚ) / 576460752303423488⟩], ![⟨(91631961395323 : ℚ) / 144115188075855872, (109894268668079 : ℚ) / 144115188075855872⟩, ⟨(8134852027299 : ℚ) / 576460752303423488, (206766290240045 : ℚ) / 1152921504606846976⟩, ⟨(-19734679046249 : ℚ) / 18014398509481984, (-1141739335840311 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg8Trace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
