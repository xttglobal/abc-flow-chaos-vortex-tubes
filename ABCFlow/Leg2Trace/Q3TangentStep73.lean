/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState74
import ABCFlow.Leg2Data.Q3TangentState73
import ABCFlow.Leg2Trace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(52570895614255 : ℚ) / 288230376151711744, (238775882833757 : ℚ) / 1152921504606846976⟩, ⟨(-60090719496969 : ℚ) / 288230376151711744, (-108099599340901 : ℚ) / 576460752303423488⟩, ⟨(-26929419941033 : ℚ) / 1152921504606846976, (6985337292063 : ℚ) / 576460752303423488⟩], ![⟨(248154685011281 : ℚ) / 288230376151711744, (589955310290555 : ℚ) / 576460752303423488⟩, ⟨(-1451224578306253 : ℚ) / 1152921504606846976, (-634973220382235 : ℚ) / 576460752303423488⟩, ⟨(296659971263633 : ℚ) / 1152921504606846976, (519390093668953 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg2Trace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
