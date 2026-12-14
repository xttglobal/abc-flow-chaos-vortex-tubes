/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState119
import ABCFlow.Leg6Data.Q2TangentState118
import ABCFlow.Leg6Trace.Q2Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(-413108968947575 : ℚ) / 576460752303423488, (-735928016606521 : ℚ) / 1152921504606846976⟩, ⟨(37557510701501 : ℚ) / 72057594037927936, (345617440228327 : ℚ) / 576460752303423488⟩, ⟨(-634270120163829 : ℚ) / 1152921504606846976, (-566250283031869 : ℚ) / 1152921504606846976⟩], ![⟨(12662339484339 : ℚ) / 4503599627370496, (3662563493711717 : ℚ) / 1152921504606846976⟩, ⟨(-3828510513374433 : ℚ) / 1152921504606846976, (-853966531560239 : ℚ) / 288230376151711744⟩, ⟨(1202162951737429 : ℚ) / 576460752303423488, (1403466081752613 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg6Trace.Q2.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
