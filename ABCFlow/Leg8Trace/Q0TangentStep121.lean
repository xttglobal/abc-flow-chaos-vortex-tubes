/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState122
import ABCFlow.Leg8Data.Q0TangentState121
import ABCFlow.Leg8Trace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(276982051451843 : ℚ) / 1152921504606846976, (330280084260135 : ℚ) / 1152921504606846976⟩, ⟨(112068858645325 : ℚ) / 1152921504606846976, (173284132778431 : ℚ) / 1152921504606846976⟩, ⟨(-426377838158547 : ℚ) / 1152921504606846976, (-188381508140247 : ℚ) / 576460752303423488⟩], ![⟨(569806238392919 : ℚ) / 576460752303423488, (1371848518018633 : ℚ) / 1152921504606846976⟩, ⟨(563602568879693 : ℚ) / 1152921504606846976, (25698908272071 : ℚ) / 36028797018963968⟩, ⟨(-26869138796939 : ℚ) / 18014398509481984, (-1482005857059251 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg8Trace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
