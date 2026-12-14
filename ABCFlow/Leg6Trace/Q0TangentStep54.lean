/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState55
import ABCFlow.Leg6Data.Q0TangentState54
import ABCFlow.Leg6Trace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(-25528188057007 : ℚ) / 1152921504606846976, (-18918334570255 : ℚ) / 1152921504606846976⟩, ⟨(-27494871179753 : ℚ) / 576460752303423488, (-24092449847797 : ℚ) / 576460752303423488⟩, ⟨(2419934633081 : ℚ) / 72057594037927936, (11093498329211 : ℚ) / 288230376151711744⟩], ![⟨(-67678283868093 : ℚ) / 576460752303423488, (-72049196360323 : ℚ) / 1152921504606846976⟩, ⟨(-476033613283967 : ℚ) / 1152921504606846976, (-395444892210189 : ℚ) / 1152921504606846976⟩, ⟨(142549674714809 : ℚ) / 288230376151711744, (305134058211067 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg6Trace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
