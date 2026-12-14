/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState88
import ABCFlow.Leg8Data.Q0TangentState87
import ABCFlow.Leg8Trace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(3333794398279 : ℚ) / 1152921504606846976, (30851936678725 : ℚ) / 1152921504606846976⟩, ⟨(-590005252524597 : ℚ) / 1152921504606846976, (-129241011610375 : ℚ) / 288230376151711744⟩, ⟨(-321516727863801 : ℚ) / 576460752303423488, (-572381573883477 : ℚ) / 1152921504606846976⟩], ![⟨(-16161250713227 : ℚ) / 288230376151711744, (26101405606987 : ℚ) / 1152921504606846976⟩, ⟨(-32209716836499 : ℚ) / 18014398509481984, (-453674497075759 : ℚ) / 288230376151711744⟩, ⟨(-63150106620967 : ℚ) / 36028797018963968, (-1766609130115061 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg8Trace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
