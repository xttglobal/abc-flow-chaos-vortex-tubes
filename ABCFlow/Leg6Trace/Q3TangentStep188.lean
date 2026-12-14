/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState189
import ABCFlow.Leg6Data.Q3TangentState188
import ABCFlow.Leg6Trace.Q3Step188

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step188 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step188
  inputBox := box188
  outputBox := box189
  tubeBox := ![![⟨(-908495465705091 : ℚ) / 1152921504606846976, (-106000921701549 : ℚ) / 144115188075855872⟩, ⟨(-698497140451669 : ℚ) / 1152921504606846976, (-161636685911917 : ℚ) / 288230376151711744⟩, ⟨(468408529091045 : ℚ) / 576460752303423488, (15659769611585 : ℚ) / 18014398509481984⟩], ![⟨(2685536906433389 : ℚ) / 1152921504606846976, (2980337103911287 : ℚ) / 1152921504606846976⟩, ⟨(2151920316600631 : ℚ) / 1152921504606846976, (1200843931756347 : ℚ) / 576460752303423488⟩, ⟨(-814556167831671 : ℚ) / 288230376151711744, (-733675577611543 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step188_accepted : step188.check = true := by
  apply step188.check_of_parts ABCFlow.Leg6Trace.Q3.step188_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
