/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState67
import ABCFlow.Leg6Data.Q3TangentState66
import ABCFlow.Leg6Trace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(-15992683582995 : ℚ) / 144115188075855872, (-62638477433111 : ℚ) / 576460752303423488⟩, ⟨(-156966248194609 : ℚ) / 1152921504606846976, (-76530270498759 : ℚ) / 576460752303423488⟩, ⟨(54526004918793 : ℚ) / 576460752303423488, (115632323073909 : ℚ) / 1152921504606846976⟩], ![⟨(-1129324032139117 : ℚ) / 1152921504606846976, (-1105096917118079 : ℚ) / 1152921504606846976⟩, ⟨(-794355407065837 : ℚ) / 576460752303423488, (-1559512156900219 : ℚ) / 1152921504606846976⟩, ⟨(527660063094397 : ℚ) / 576460752303423488, (569080851790611 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg6Trace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
