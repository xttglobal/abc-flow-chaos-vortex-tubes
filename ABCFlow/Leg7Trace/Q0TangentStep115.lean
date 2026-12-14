/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState116
import ABCFlow.Leg7Data.Q0TangentState115
import ABCFlow.Leg7Trace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(92386506434487 : ℚ) / 1152921504606846976, (115117137111319 : ℚ) / 1152921504606846976⟩, ⟨(-190030077252493 : ℚ) / 1152921504606846976, (-145248534737647 : ℚ) / 1152921504606846976⟩, ⟨(-163444213461585 : ℚ) / 576460752303423488, (-76503134263057 : ℚ) / 288230376151711744⟩], ![⟨(451855315376813 : ℚ) / 1152921504606846976, (136651978013209 : ℚ) / 288230376151711744⟩, ⟨(-642702801279239 : ℚ) / 1152921504606846976, (-459743438757385 : ℚ) / 1152921504606846976⟩, ⟨(-1199367256319789 : ℚ) / 1152921504606846976, (-1129046032307445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg7Trace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
