/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState156
import ABCFlow.Leg6Data.Q0TangentState155
import ABCFlow.Leg6Trace.Q0Step155

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step155 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step155
  inputBox := box155
  outputBox := box156
  tubeBox := ![![⟨(155560610977939 : ℚ) / 576460752303423488, (91033796152657 : ℚ) / 288230376151711744⟩, ⟨(890707346426071 : ℚ) / 576460752303423488, (482708953605503 : ℚ) / 288230376151711744⟩, ⟨(922966384228659 : ℚ) / 576460752303423488, (998586178571701 : ℚ) / 576460752303423488⟩], ![⟨(-898365368836335 : ℚ) / 1152921504606846976, (-392475137306457 : ℚ) / 576460752303423488⟩, ⟨(-605702316962357 : ℚ) / 144115188075855872, (-4417558838153763 : ℚ) / 1152921504606846976⟩, ⟨(-4715992582712439 : ℚ) / 1152921504606846976, (-4269156092160169 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step155_accepted : step155.check = true := by
  apply step155.check_of_parts ABCFlow.Leg6Trace.Q0.step155_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
