/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState122
import ABCFlow.Leg8Data.Q2TangentState121
import ABCFlow.Leg8Trace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(276636300423847 : ℚ) / 1152921504606846976, (329946448639443 : ℚ) / 1152921504606846976⟩, ⟨(111251177634149 : ℚ) / 1152921504606846976, (172515039266985 : ℚ) / 1152921504606846976⟩, ⟨(-426296388852305 : ℚ) / 1152921504606846976, (-376697854787723 : ℚ) / 1152921504606846976⟩], ![⟨(17900567021515 : ℚ) / 18014398509481984, (689694203260143 : ℚ) / 576460752303423488⟩, ⟨(281657534391287 : ℚ) / 576460752303423488, (411941248346105 : ℚ) / 576460752303423488⟩, ⟨(-1730341244585059 : ℚ) / 1152921504606846976, (-1491357287919659 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg8Trace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
