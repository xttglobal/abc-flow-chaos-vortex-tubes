/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState56
import ABCFlow.Leg2Data.Q3TangentState55
import ABCFlow.Leg2Trace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(360250536548267 : ℚ) / 1152921504606846976, (413012070732067 : ℚ) / 1152921504606846976⟩, ⟨(-175328906739465 : ℚ) / 576460752303423488, (-4692602935303 : ℚ) / 18014398509481984⟩, ⟨(17086723627263 : ℚ) / 72057594037927936, (157762504534403 : ℚ) / 576460752303423488⟩], ![⟨(1057661022704125 : ℚ) / 576460752303423488, (2437049119162413 : ℚ) / 1152921504606846976⟩, ⟨(-2513093612003447 : ℚ) / 1152921504606846976, (-553284161621417 : ℚ) / 288230376151711744⟩, ⟨(1462055943155889 : ℚ) / 1152921504606846976, (220600447042993 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg2Trace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
