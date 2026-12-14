/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState21
import ABCFlow.Leg2Data.Q0TangentState20
import ABCFlow.Leg2Trace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2329682657007 : ℚ) / 1152921504606846976, (2642912903687 : ℚ) / 1152921504606846976⟩, ⟨(-79460323081 : ℚ) / 288230376151711744, (-74948235879 : ℚ) / 288230376151711744⟩, ⟨(2477753290689 : ℚ) / 1152921504606846976, (2720550599497 : ℚ) / 1152921504606846976⟩], ![⟨(-73354892578129 : ℚ) / 1152921504606846976, (-61655208330275 : ℚ) / 1152921504606846976⟩, ⟨(-135278225172933 : ℚ) / 288230376151711744, (-513377690605503 : ℚ) / 1152921504606846976⟩, ⟨(-252873235083291 : ℚ) / 576460752303423488, (-478738603934837 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg2Trace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
