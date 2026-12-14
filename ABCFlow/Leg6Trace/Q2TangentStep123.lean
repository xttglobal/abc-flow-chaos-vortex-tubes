/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState124
import ABCFlow.Leg6Data.Q2TangentState123
import ABCFlow.Leg6Trace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(-1022684126549175 : ℚ) / 1152921504606846976, (-1002757463993877 : ℚ) / 1152921504606846976⟩, ⟨(899954354120941 : ℚ) / 1152921504606846976, (930742621469113 : ℚ) / 1152921504606846976⟩, ⟨(-380734146516715 : ℚ) / 576460752303423488, (-732116174711403 : ℚ) / 1152921504606846976⟩], ![⟨(4373853698412291 : ℚ) / 1152921504606846976, (1126928083508475 : ℚ) / 288230376151711744⟩, ⟨(-1202686595597139 : ℚ) / 288230376151711744, (-2341242650945911 : ℚ) / 576460752303423488⟩, ⟨(1815272863189773 : ℚ) / 576460752303423488, (3748710200965531 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg6Trace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
