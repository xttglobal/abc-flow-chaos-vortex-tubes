/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState189
import ABCFlow.Leg6Data.Q0TangentState188
import ABCFlow.Leg6Trace.Q0Step188

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step188 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step188
  inputBox := box188
  outputBox := box189
  tubeBox := ![![⟨(-455330473591593 : ℚ) / 576460752303423488, (-212624423538059 : ℚ) / 288230376151711744⟩, ⟨(-350428212382989 : ℚ) / 576460752303423488, (-649186870621465 : ℚ) / 1152921504606846976⟩, ⟨(234761133194143 : ℚ) / 288230376151711744, (1004043551553969 : ℚ) / 1152921504606846976⟩], ![⟨(668668823572763 : ℚ) / 288230376151711744, (2966456883355875 : ℚ) / 1152921504606846976⟩, ⟨(2145467867537801 : ℚ) / 1152921504606846976, (2392677357210847 : ℚ) / 1152921504606846976⟩, ⟨(-3241585577943795 : ℚ) / 1152921504606846976, (-1460818732813967 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step188_accepted : step188.check = true := by
  apply step188.check_of_parts ABCFlow.Leg6Trace.Q0.step188_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
