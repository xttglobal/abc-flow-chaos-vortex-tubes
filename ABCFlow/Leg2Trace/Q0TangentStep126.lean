/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState127
import ABCFlow.Leg2Data.Q0TangentState126
import ABCFlow.Leg2Trace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(514666389922511 : ℚ) / 1152921504606846976, (569114884533335 : ℚ) / 1152921504606846976⟩, ⟨(97582218790273 : ℚ) / 288230376151711744, (441661321279699 : ℚ) / 1152921504606846976⟩, ⟨(-319507342329369 : ℚ) / 576460752303423488, (-292654973736033 : ℚ) / 576460752303423488⟩], ![⟨(2399473853187607 : ℚ) / 1152921504606846976, (2684471425278505 : ℚ) / 1152921504606846976⟩, ⟨(1919849144057195 : ℚ) / 1152921504606846976, (1092345825064557 : ℚ) / 576460752303423488⟩, ⟨(-3029271717002207 : ℚ) / 1152921504606846976, (-2737217129231203 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg2Trace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
