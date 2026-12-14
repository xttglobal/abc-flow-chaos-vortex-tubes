/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState155
import ABCFlow.Leg6Data.Q0TangentState154
import ABCFlow.Leg6Trace.Q0Step154

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step154 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step154
  inputBox := box154
  outputBox := box155
  tubeBox := ![![⟨(131924086233487 : ℚ) / 576460752303423488, (322120266756941 : ℚ) / 1152921504606846976⟩, ⟨(1656874503295543 : ℚ) / 1152921504606846976, (56977737551713 : ℚ) / 36028797018963968⟩, ⟨(1719784829438883 : ℚ) / 1152921504606846976, (471041242742699 : ℚ) / 288230376151711744⟩], ![⟨(-207339523791837 : ℚ) / 288230376151711744, (-350885652497633 : ℚ) / 576460752303423488⟩, ⟨(-4587324023136349 : ℚ) / 1152921504606846976, (-4121382059582751 : ℚ) / 1152921504606846976⟩, ⟨(-554137170217787 : ℚ) / 144115188075855872, (-1978397653824875 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step154_accepted : step154.check = true := by
  apply step154.check_of_parts ABCFlow.Leg6Trace.Q0.step154_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
