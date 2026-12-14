/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState44
import ABCFlow.Leg6Data.Q0TangentState43
import ABCFlow.Leg6Trace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(12588248019073 : ℚ) / 1152921504606846976, (13795747796543 : ℚ) / 1152921504606846976⟩, ⟨(-728769748097 : ℚ) / 36028797018963968, (-11396659080363 : ℚ) / 576460752303423488⟩, ⟨(8711391780781 : ℚ) / 1152921504606846976, (10494449221471 : ℚ) / 1152921504606846976⟩], ![⟨(42663970461653 : ℚ) / 288230376151711744, (179913554453293 : ℚ) / 1152921504606846976⟩, ⟨(62870573500355 : ℚ) / 576460752303423488, (91732424259623 : ℚ) / 576460752303423488⟩, ⟨(550562192763925 : ℚ) / 1152921504606846976, (146749008868245 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg6Trace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
