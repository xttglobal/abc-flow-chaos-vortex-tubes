/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState135
import ABCFlow.Leg6Data.Q0TangentState134
import ABCFlow.Leg6Trace.Q0Step134

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step134 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step134
  inputBox := box134
  outputBox := box135
  tubeBox := ![![⟨(-391306741671403 : ℚ) / 1152921504606846976, (-346151739756139 : ℚ) / 1152921504606846976⟩, ⟨(676839861321 : ℚ) / 2251799813685248, (382082778212497 : ℚ) / 1152921504606846976⟩, ⟨(9550172170443 : ℚ) / 576460752303423488, (43063448838669 : ℚ) / 576460752303423488⟩], ![⟨(536578303020075 : ℚ) / 576460752303423488, (1307735863696441 : ℚ) / 1152921504606846976⟩, ⟨(-871913584746289 : ℚ) / 576460752303423488, (-759492413189239 : ℚ) / 576460752303423488⟩, ⟨(6510425396479 : ℚ) / 18014398509481984, (679771195765485 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step134_accepted : step134.check = true := by
  apply step134.check_of_parts ABCFlow.Leg6Trace.Q0.step134_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
