/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState121
import ABCFlow.Leg7Data.Q0TangentState120
import ABCFlow.Leg7Trace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(212214099995793 : ℚ) / 1152921504606846976, (254528685397921 : ℚ) / 1152921504606846976⟩, ⟨(3681155518343 : ℚ) / 288230376151711744, (68272446416085 : ℚ) / 1152921504606846976⟩, ⟨(-368567707175051 : ℚ) / 1152921504606846976, (-83813146109959 : ℚ) / 288230376151711744⟩], ![⟨(919959756925905 : ℚ) / 1152921504606846976, (1112400803110225 : ℚ) / 1152921504606846976⟩, ⟨(89605794271017 : ℚ) / 576460752303423488, (51515937106249 : ℚ) / 144115188075855872⟩, ⟨(-1505661024214201 : ℚ) / 1152921504606846976, (-1327370416123311 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg7Trace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
