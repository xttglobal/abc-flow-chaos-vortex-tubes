/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState128
import ABCFlow.Leg4Data.Q0TangentState127
import ABCFlow.Leg4Trace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(527397001060691 : ℚ) / 1152921504606846976, (308911894924707 : ℚ) / 576460752303423488⟩, ⟨(98067203008665 : ℚ) / 288230376151711744, (14987263485591 : ℚ) / 36028797018963968⟩, ⟨(-701093236313483 : ℚ) / 1152921504606846976, (-152955544229655 : ℚ) / 288230376151711744⟩], ![⟨(532738103585953 : ℚ) / 288230376151711744, (2538645993252781 : ℚ) / 1152921504606846976⟩, ⟨(1669780287365573 : ℚ) / 1152921504606846976, (64300775126241 : ℚ) / 36028797018963968⟩, ⟨(-2890071701079153 : ℚ) / 1152921504606846976, (-2471717475287035 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg4Trace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
