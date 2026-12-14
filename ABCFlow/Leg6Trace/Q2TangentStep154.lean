/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState155
import ABCFlow.Leg6Data.Q2TangentState154
import ABCFlow.Leg6Trace.Q2Step154

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step154 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step154
  inputBox := box154
  outputBox := box155
  tubeBox := ![![⟨(131540073221565 : ℚ) / 576460752303423488, (321488438163183 : ℚ) / 1152921504606846976⟩, ⟨(1655427742530371 : ℚ) / 1152921504606846976, (911111706176425 : ℚ) / 576460752303423488⟩, ⟨(859212548888915 : ℚ) / 576460752303423488, (117694674974331 : ℚ) / 72057594037927936⟩], ![⟨(-416355484146159 : ℚ) / 576460752303423488, (-704009698957907 : ℚ) / 1152921504606846976⟩, ⟨(-4608706967764489 : ℚ) / 1152921504606846976, (-4139433469627173 : ℚ) / 1152921504606846976⟩, ⟨(-4454241646162469 : ℚ) / 1152921504606846976, (-496842578267061 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step154_accepted : step154.check = true := by
  apply step154.check_of_parts ABCFlow.Leg6Trace.Q2.step154_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
