/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState118
import ABCFlow.Leg6Data.Q0TangentState117
import ABCFlow.Leg6Trace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(-185529908513757 : ℚ) / 288230376151711744, (-652673119411985 : ℚ) / 1152921504606846976⟩, ⟨(259311595733301 : ℚ) / 576460752303423488, (303247588163567 : ℚ) / 576460752303423488⟩, ⟨(-285714385391681 : ℚ) / 576460752303423488, (-252060495111251 : ℚ) / 576460752303423488⟩], ![⟨(11159645958415 : ℚ) / 4503599627370496, (1635441539746579 : ℚ) / 576460752303423488⟩, ⟨(-3440067049520289 : ℚ) / 1152921504606846976, (-3042387884907267 : ℚ) / 1152921504606846976⟩, ⟨(2030831249143209 : ℚ) / 1152921504606846976, (606923243657545 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg6Trace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
