/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState8
import ABCFlow.Leg6Data.Q3TangentState7
import ABCFlow.Leg6Trace.Q3Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-14132746782589 : ℚ) / 1152921504606846976, (-6837230977919 : ℚ) / 576460752303423488⟩, ⟨(-5086280853655 : ℚ) / 576460752303423488, (-9007045729411 : ℚ) / 1152921504606846976⟩, ⟨(88916565661 : ℚ) / 72057594037927936, (1509148654535 : ℚ) / 1152921504606846976⟩], ![⟨(-29409501224203 : ℚ) / 1152921504606846976, (-2884205360149 : ℚ) / 144115188075855872⟩, ⟨(58390540964831 : ℚ) / 576460752303423488, (122683899255625 : ℚ) / 1152921504606846976⟩, ⟨(48426820401033 : ℚ) / 576460752303423488, (56780260757655 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg6Trace.Q3.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
