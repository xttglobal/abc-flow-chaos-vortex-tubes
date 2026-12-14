/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState30
import ABCFlow.Leg7Data.Q1TangentState29
import ABCFlow.Leg7Trace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(3854583649877 : ℚ) / 576460752303423488, (2199612942601 : ℚ) / 288230376151711744⟩, ⟨(-2464673321535 : ℚ) / 1152921504606846976, (-1940387048565 : ℚ) / 1152921504606846976⟩, ⟨(3170712229907 : ℚ) / 576460752303423488, (3525339421015 : ℚ) / 576460752303423488⟩], ![⟨(1411593181751 : ℚ) / 576460752303423488, (2761096921325 : ℚ) / 288230376151711744⟩, ⟨(-797940445870853 : ℚ) / 1152921504606846976, (-774596472515425 : ℚ) / 1152921504606846976⟩, ⟨(-369433120763103 : ℚ) / 576460752303423488, (-720454791319609 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg7Trace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
