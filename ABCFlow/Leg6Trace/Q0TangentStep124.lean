/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState125
import ABCFlow.Leg6Data.Q0TangentState124
import ABCFlow.Leg6Trace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(-503911668822477 : ℚ) / 576460752303423488, (-959523390749007 : ℚ) / 1152921504606846976⟩, ⟨(220099465787573 : ℚ) / 288230376151711744, (916456537895577 : ℚ) / 1152921504606846976⟩, ⟨(-736244076024541 : ℚ) / 1152921504606846976, (-680697160896541 : ℚ) / 1152921504606846976⟩], ![⟨(1032905476147859 : ℚ) / 288230376151711744, (2199181401023389 : ℚ) / 576460752303423488⟩, ⟨(-2361726695838417 : ℚ) / 576460752303423488, (-4497259542705487 : ℚ) / 1152921504606846976⟩, ⟨(3469427339684431 : ℚ) / 1152921504606846976, (3670968599535073 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg6Trace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
