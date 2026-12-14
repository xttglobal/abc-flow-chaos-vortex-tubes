/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState142
import ABCFlow.Leg6Data.Q0TangentState141
import ABCFlow.Leg6Trace.Q0Step141

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step141 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step141
  inputBox := box141
  outputBox := box142
  tubeBox := ![![⟨(-216076207557843 : ℚ) / 1152921504606846976, (-48910800137757 : ℚ) / 288230376151711744⟩, ⟨(2931364137785 : ℚ) / 9007199254740992, (204964944779953 : ℚ) / 576460752303423488⟩, ⟨(401784605845339 : ℚ) / 1152921504606846976, (460218076192503 : ℚ) / 1152921504606846976⟩], ![⟨(357370754564513 : ℚ) / 1152921504606846976, (224956003545475 : ℚ) / 576460752303423488⟩, ⟨(-20186187310231 : ℚ) / 18014398509481984, (-152918698436765 : ℚ) / 144115188075855872⟩, ⟨(-398281278682237 : ℚ) / 576460752303423488, (-306306105429559 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step141_accepted : step141.check = true := by
  apply step141.check_of_parts ABCFlow.Leg6Trace.Q0.step141_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
