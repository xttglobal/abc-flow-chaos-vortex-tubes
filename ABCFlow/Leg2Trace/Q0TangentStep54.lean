/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState55
import ABCFlow.Leg2Data.Q0TangentState54
import ABCFlow.Leg2Trace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(156358396921323 : ℚ) / 576460752303423488, (180582527041809 : ℚ) / 576460752303423488⟩, ⟨(-150605078532389 : ℚ) / 576460752303423488, (-255943551977465 : ℚ) / 1152921504606846976⟩, ⟨(235627236224081 : ℚ) / 1152921504606846976, (68549955670925 : ℚ) / 288230376151711744⟩], ![⟨(908299956946135 : ℚ) / 576460752303423488, (527343810933369 : ℚ) / 288230376151711744⟩, ⟨(-275995875091787 : ℚ) / 144115188075855872, (-971488716213785 : ℚ) / 576460752303423488⟩, ⟨(1182101619965623 : ℚ) / 1152921504606846976, (1458991770816837 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg2Trace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
