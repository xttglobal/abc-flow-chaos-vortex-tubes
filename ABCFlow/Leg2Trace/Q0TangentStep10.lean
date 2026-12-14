/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState11
import ABCFlow.Leg2Data.Q0TangentState10
import ABCFlow.Leg2Trace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(168975484651 : ℚ) / 1152921504606846976, (44811283457 : ℚ) / 144115188075855872⟩, ⟨(-325701969551 : ℚ) / 288230376151711744, (-142594400547 : ℚ) / 144115188075855872⟩, ⟨(1266826319741 : ℚ) / 1152921504606846976, (163852351765 : ℚ) / 144115188075855872⟩], ![⟨(-260938856780723 : ℚ) / 1152921504606846976, (-234703724755285 : ℚ) / 1152921504606846976⟩, ⟨(-135448984023647 : ℚ) / 576460752303423488, (-240112422423723 : ℚ) / 1152921504606846976⟩, ⟨(-231313187745939 : ℚ) / 1152921504606846976, (-202464637244111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg2Trace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
