/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState118
import ABCFlow.Leg6Data.Q2TangentState117
import ABCFlow.Leg6Trace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(-370442614153939 : ℚ) / 576460752303423488, (-651412382602369 : ℚ) / 1152921504606846976⟩, ⟨(517252734277131 : ℚ) / 1152921504606846976, (605104891861073 : ℚ) / 1152921504606846976⟩, ⟨(-570497343318643 : ℚ) / 1152921504606846976, (-503176587908029 : ℚ) / 1152921504606846976⟩], ![⟨(2861942678588751 : ℚ) / 1152921504606846976, (819395549871793 : ℚ) / 288230376151711744⟩, ⟨(-3446223627501135 : ℚ) / 1152921504606846976, (-3047235526308835 : ℚ) / 1152921504606846976⟩, ⟨(1016269628905049 : ℚ) / 576460752303423488, (2430763230041875 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg6Trace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
