/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState44
import ABCFlow.Leg4Data.Q2TangentState43
import ABCFlow.Leg4Trace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(1536892660149 : ℚ) / 36028797018963968, (57537906017461 : ℚ) / 1152921504606846976⟩, ⟨(-18567910913531 : ℚ) / 576460752303423488, (-481087128237 : ℚ) / 18014398509481984⟩, ⟨(33893874527081 : ℚ) / 1152921504606846976, (9969408498523 : ℚ) / 288230376151711744⟩], ![⟨(241395699984469 : ℚ) / 1152921504606846976, (71856134987747 : ℚ) / 288230376151711744⟩, ⟨(-201656052939613 : ℚ) / 288230376151711744, (-396850328779243 : ℚ) / 576460752303423488⟩, ⟨(-421543637943813 : ℚ) / 1152921504606846976, (-180599124751635 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg4Trace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
