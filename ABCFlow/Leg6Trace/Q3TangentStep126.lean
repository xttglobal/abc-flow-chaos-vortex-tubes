/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState127
import ABCFlow.Leg6Data.Q3TangentState126
import ABCFlow.Leg6Trace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(-909777994471351 : ℚ) / 1152921504606846976, (-414212713140125 : ℚ) / 576460752303423488⟩, ⟨(384032858780057 : ℚ) / 576460752303423488, (420085569248869 : ℚ) / 576460752303423488⟩, ⟨(-621942051829923 : ℚ) / 1152921504606846976, (-533479108428209 : ℚ) / 1152921504606846976⟩], ![⟨(3493152831232661 : ℚ) / 1152921504606846976, (1957492417038379 : ℚ) / 576460752303423488⟩, ⟨(-2152388069216509 : ℚ) / 576460752303423488, (-3903261243120467 : ℚ) / 1152921504606846976⟩, ⟨(45579700739309 : ℚ) / 18014398509481984, (1642089888059659 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg6Trace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
