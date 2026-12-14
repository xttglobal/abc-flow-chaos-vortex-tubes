/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState113
import ABCFlow.Leg6Data.Q0TangentState112
import ABCFlow.Leg6Trace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(-184772751970599 : ℚ) / 576460752303423488, (-78885265715003 : ℚ) / 288230376151711744⟩, ⟨(202612159774919 : ℚ) / 1152921504606846976, (125791834188787 : ℚ) / 576460752303423488⟩, ⟨(-147521253932693 : ℚ) / 576460752303423488, (-128178815889487 : ℚ) / 576460752303423488⟩], ![⟨(1349547953897291 : ℚ) / 1152921504606846976, (1596054099651673 : ℚ) / 1152921504606846976⟩, ⟨(-1913277604814197 : ℚ) / 1152921504606846976, (-1713754605689521 : ℚ) / 1152921504606846976⟩, ⟨(135102969251597 : ℚ) / 288230376151711744, (394031652603283 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg6Trace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
