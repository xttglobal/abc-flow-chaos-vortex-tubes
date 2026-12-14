/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState62
import ABCFlow.Leg7Data.Q2TangentState61
import ABCFlow.Leg7Trace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(365417343379381 : ℚ) / 576460752303423488, (784880825305747 : ℚ) / 1152921504606846976⟩, ⟨(-720159499047517 : ℚ) / 1152921504606846976, (-330868615685659 : ℚ) / 576460752303423488⟩, ⟨(563064027053753 : ℚ) / 1152921504606846976, (151306661681249 : ℚ) / 288230376151711744⟩], ![⟨(1958744487121537 : ℚ) / 576460752303423488, (527342143205471 : ℚ) / 144115188075855872⟩, ⟨(-542420130120617 : ℚ) / 144115188075855872, (-4018411025062761 : ℚ) / 1152921504606846976⟩, ⟨(1565452311706981 : ℚ) / 576460752303423488, (1711955708828265 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg7Trace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
