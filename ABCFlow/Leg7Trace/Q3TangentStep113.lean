/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState114
import ABCFlow.Leg7Data.Q3TangentState113
import ABCFlow.Leg7Trace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(27713807160867 : ℚ) / 576460752303423488, (19044314067771 : ℚ) / 288230376151711744⟩, ⟨(-275247373880453 : ℚ) / 1152921504606846976, (-226020838293709 : ℚ) / 1152921504606846976⟩, ⟨(-369866832786119 : ℚ) / 1152921504606846976, (-334399180969053 : ℚ) / 1152921504606846976⟩], ![⟨(323331554389873 : ℚ) / 1152921504606846976, (201611148586173 : ℚ) / 576460752303423488⟩, ⟨(-244929637351821 : ℚ) / 288230376151711744, (-391712963400735 : ℚ) / 576460752303423488⟩, ⟨(-1336077526625657 : ℚ) / 1152921504606846976, (-1210854625571137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg7Trace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
