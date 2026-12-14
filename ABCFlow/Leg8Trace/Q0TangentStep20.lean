/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState21
import ABCFlow.Leg8Data.Q0TangentState20
import ABCFlow.Leg8Trace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(664547924235 : ℚ) / 288230376151711744, (1507565284743 : ℚ) / 576460752303423488⟩, ⟨(-366351946935 : ℚ) / 1152921504606846976, (-86341800573 : ℚ) / 288230376151711744⟩, ⟨(2824334165729 : ℚ) / 1152921504606846976, (1550510547339 : ℚ) / 576460752303423488⟩], ![⟨(-73278419246567 : ℚ) / 1152921504606846976, (-61587311865581 : ℚ) / 1152921504606846976⟩, ⟨(-135643725480275 : ℚ) / 288230376151711744, (-514595938496117 : ℚ) / 1152921504606846976⟩, ⟨(-507722603492985 : ℚ) / 1152921504606846976, (-480521503946481 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg8Trace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
