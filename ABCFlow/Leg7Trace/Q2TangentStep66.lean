/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState67
import ABCFlow.Leg7Data.Q2TangentState66
import ABCFlow.Leg7Trace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(643709508724645 : ℚ) / 1152921504606846976, (705562670143073 : ℚ) / 1152921504606846976⟩, ⟨(-2631708670495 : ℚ) / 4503599627370496, (-617925965684163 : ℚ) / 1152921504606846976⟩, ⟨(221537540737885 : ℚ) / 576460752303423488, (507969303094045 : ℚ) / 1152921504606846976⟩], ![⟨(3351013819630229 : ℚ) / 1152921504606846976, (1860154496588607 : ℚ) / 576460752303423488⟩, ⟨(-1991253939879249 : ℚ) / 576460752303423488, (-907958867019637 : ℚ) / 288230376151711744⟩, ⟨(85141596894469 : ℚ) / 36028797018963968, (764298664235333 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg7Trace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
