/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState160
import ABCFlow.Leg6Data.Q2TangentState159
import ABCFlow.Leg6Trace.Q2Step159

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step159 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step159
  inputBox := box159
  outputBox := box160
  tubeBox := ![![⟨(376376356864597 : ℚ) / 1152921504606846976, (99658825980263 : ℚ) / 288230376151711744⟩, ⟨(1812260378022781 : ℚ) / 1152921504606846976, (1928581900786423 : ℚ) / 1152921504606846976⟩, ⟨(1915217977106447 : ℚ) / 1152921504606846976, (2024150467271769 : ℚ) / 1152921504606846976⟩], ![⟨(-886599193558689 : ℚ) / 1152921504606846976, (-391674159000401 : ℚ) / 576460752303423488⟩, ⟨(-2430338761948929 : ℚ) / 576460752303423488, (-2253268983485641 : ℚ) / 576460752303423488⟩, ⟨(-301792779294259 : ℚ) / 72057594037927936, (-4496323480211667 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step159_accepted : step159.check = true := by
  apply step159.check_of_parts ABCFlow.Leg6Trace.Q2.step159_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
