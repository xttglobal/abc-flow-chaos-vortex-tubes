/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState98
import ABCFlow.Leg8Data.Q2TangentState97
import ABCFlow.Leg8Trace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-276294300191635 : ℚ) / 1152921504606846976, (-4099959764173 : ℚ) / 18014398509481984⟩, ⟨(-324588338013821 : ℚ) / 288230376151711744, (-318243304863775 : ℚ) / 288230376151711744⟩, ⟨(-338917337692665 : ℚ) / 288230376151711744, (-165798747597565 : ℚ) / 144115188075855872⟩], ![⟨(-877712542832217 : ℚ) / 1152921504606846976, (-841727084582081 : ℚ) / 1152921504606846976⟩, ⟨(-4421104884657269 : ℚ) / 1152921504606846976, (-4310103274820711 : ℚ) / 1152921504606846976⟩, ⟨(-2242307386373327 : ℚ) / 576460752303423488, (-272288707148463 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg8Trace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
