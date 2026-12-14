/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState102
import ABCFlow.Leg8Data.Q2TangentState101
import ABCFlow.Leg8Trace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-110976123981185 : ℚ) / 576460752303423488, (-190981302201431 : ℚ) / 1152921504606846976⟩, ⟨(-132347275134025 : ℚ) / 144115188075855872, (-949071498899267 : ℚ) / 1152921504606846976⟩, ⟨(-1130628363667255 : ℚ) / 1152921504606846976, (-510121632207541 : ℚ) / 576460752303423488⟩], ![⟨(-657730699305319 : ℚ) / 1152921504606846976, (-539439985469079 : ℚ) / 1152921504606846976⟩, ⟨(-903105476861081 : ℚ) / 288230376151711744, (-3223189125590575 : ℚ) / 1152921504606846976⟩, ⟨(-3742801450307221 : ℚ) / 1152921504606846976, (-3356406687144553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg8Trace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
