/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState6
import ABCFlow.Leg8Data.Q2TangentState5
import ABCFlow.Leg8Trace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-327972126091 : ℚ) / 576460752303423488, (-538544171705 : ℚ) / 1152921504606846976⟩, ⟨(-2134551272643 : ℚ) / 1152921504606846976, (-519299092301 : ℚ) / 288230376151711744⟩, ⟨(32739720691 : ℚ) / 36028797018963968, (1210967581471 : ℚ) / 1152921504606846976⟩], ![⟨(-364790242448057 : ℚ) / 1152921504606846976, (-351179828178403 : ℚ) / 1152921504606846976⟩, ⟨(-101079958765895 : ℚ) / 1152921504606846976, (-54530988256749 : ℚ) / 1152921504606846976⟩, ⟨(-24060504423753 : ℚ) / 288230376151711744, (-74477857621373 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg8Trace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
