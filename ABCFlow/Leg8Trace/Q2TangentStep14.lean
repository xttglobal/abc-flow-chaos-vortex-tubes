/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState15
import ABCFlow.Leg8Data.Q2TangentState14
import ABCFlow.Leg8Trace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(266681427959 : ℚ) / 288230376151711744, (647043515015 : ℚ) / 576460752303423488⟩, ⟨(-103647529441 : ℚ) / 144115188075855872, (-339879677593 : ℚ) / 576460752303423488⟩, ⟨(1732733508903 : ℚ) / 1152921504606846976, (231680244039 : ℚ) / 144115188075855872⟩], ![⟨(-82933852866089 : ℚ) / 576460752303423488, (-72136239179547 : ℚ) / 576460752303423488⟩, ⟨(-47214439145515 : ℚ) / 144115188075855872, (-21934549195327 : ℚ) / 72057594037927936⟩, ⟨(-172286580291193 : ℚ) / 576460752303423488, (-39577233452693 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg8Trace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
