/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState181
import ABCFlow.Leg6Data.Q0TangentState180
import ABCFlow.Leg6Trace.Q0Step180

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step180 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step180
  inputBox := box180
  outputBox := box181
  tubeBox := ![![⟨(-322100399625225 : ℚ) / 1152921504606846976, (-32370190542415 : ℚ) / 144115188075855872⟩, ⟨(-60889118601297 : ℚ) / 1152921504606846976, (12996681691883 : ℚ) / 1152921504606846976⟩, ⟨(418537716413983 : ℚ) / 1152921504606846976, (468307778814565 : ℚ) / 1152921504606846976⟩], ![⟨(54401075141861 : ℚ) / 72057594037927936, (551353521403187 : ℚ) / 576460752303423488⟩, ⟨(37561755955617 : ℚ) / 576460752303423488, (327185250995961 : ℚ) / 1152921504606846976⟩, ⟨(-346194075070617 : ℚ) / 288230376151711744, (-289985686160553 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step180_accepted : step180.check = true := by
  apply step180.check_of_parts ABCFlow.Leg6Trace.Q0.step180_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
