/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState186
import ABCFlow.Leg6Data.Q3TangentState185
import ABCFlow.Leg6Trace.Q3Step185

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step185 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step185
  inputBox := box185
  outputBox := box186
  tubeBox := ![![⟨(-679698598111531 : ℚ) / 1152921504606846976, (-138098092789271 : ℚ) / 288230376151711744⟩, ⟨(-234937473372597 : ℚ) / 576460752303423488, (-343994901365289 : ℚ) / 1152921504606846976⟩, ⟨(657635930790393 : ℚ) / 1152921504606846976, (785796532135465 : ℚ) / 1152921504606846976⟩], ![⟨(1761713047241497 : ℚ) / 1152921504606846976, (1121290497012113 : ℚ) / 576460752303423488⟩, ⟨(1187837714356959 : ℚ) / 1152921504606846976, (827036013125549 : ℚ) / 576460752303423488⟩, ⟨(-1260016255958609 : ℚ) / 576460752303423488, (-1001814054228777 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step185_accepted : step185.check = true := by
  apply step185.check_of_parts ABCFlow.Leg6Trace.Q3.step185_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
