/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState92
import ABCFlow.Leg8Data.Q2TangentState91
import ABCFlow.Leg8Trace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-66560592164535 : ℚ) / 576460752303423488, (-23572105710123 : ℚ) / 288230376151711744⟩, ⟨(-963308544969329 : ℚ) / 1152921504606846976, (-857810523470809 : ℚ) / 1152921504606846976⟩, ⟨(-250106056714029 : ℚ) / 288230376151711744, (-898746294747137 : ℚ) / 1152921504606846976⟩], ![⟨(-245180056382139 : ℚ) / 576460752303423488, (-369783294558845 : ℚ) / 1152921504606846976⟩, ⟨(-1655377186963023 : ℚ) / 576460752303423488, (-2943370233715015 : ℚ) / 1152921504606846976⟩, ⟨(-3263052522998357 : ℚ) / 1152921504606846976, (-2898074769312473 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg8Trace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
