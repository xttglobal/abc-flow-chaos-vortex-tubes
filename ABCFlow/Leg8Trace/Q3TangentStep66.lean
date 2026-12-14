/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState67
import ABCFlow.Leg8Data.Q3TangentState66
import ABCFlow.Leg8Trace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(274783425938801 : ℚ) / 576460752303423488, (611941650757917 : ℚ) / 1152921504606846976⟩, ⟨(-587142747114701 : ℚ) / 1152921504606846976, (-132289532720547 : ℚ) / 288230376151711744⟩, ⟨(355125561017175 : ℚ) / 1152921504606846976, (421711176507701 : ℚ) / 1152921504606846976⟩], ![⟨(2729924679139781 : ℚ) / 1152921504606846976, (3086093690008257 : ℚ) / 1152921504606846976⟩, ⟨(-1671151120086417 : ℚ) / 576460752303423488, (-2994432216020715 : ℚ) / 1152921504606846976⟩, ⟨(1089444179355437 : ℚ) / 576460752303423488, (2512011595090111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg8Trace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
