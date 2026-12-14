/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState171
import ABCFlow.Leg6Data.Q3TangentState170
import ABCFlow.Leg6Trace.Q3Step170

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step170 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step170
  inputBox := box170
  outputBox := box171
  tubeBox := ![![⟨(-12819273620209 : ℚ) / 576460752303423488, (8301898725071 : ℚ) / 1152921504606846976⟩, ⟨(249780181038979 : ℚ) / 576460752303423488, (590816502201075 : ℚ) / 1152921504606846976⟩, ⟨(288972619585547 : ℚ) / 576460752303423488, (333838943316147 : ℚ) / 576460752303423488⟩], ![⟨(199500763713725 : ℚ) / 1152921504606846976, (145821575692561 : ℚ) / 576460752303423488⟩, ⟨(-774331499227431 : ℚ) / 576460752303423488, (-1286597400701047 : ℚ) / 1152921504606846976⟩, ⟨(-1604912477273019 : ℚ) / 1152921504606846976, (-1365985383651877 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step170_accepted : step170.check = true := by
  apply step170.check_of_parts ABCFlow.Leg6Trace.Q3.step170_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
