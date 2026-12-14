/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState95
import ABCFlow.Leg7Data.Q3TangentState94
import ABCFlow.Leg7Trace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-27244887924787 : ℚ) / 144115188075855872, (-176812414597985 : ℚ) / 1152921504606846976⟩, ⟨(-1232109055380287 : ℚ) / 1152921504606846976, (-559425560701305 : ℚ) / 576460752303423488⟩, ⟨(-317080592620205 : ℚ) / 288230376151711744, (-578551141734853 : ℚ) / 576460752303423488⟩], ![⟨(-197530294264709 : ℚ) / 288230376151711744, (-163857098961537 : ℚ) / 288230376151711744⟩, ⟨(-1107419801329155 : ℚ) / 288230376151711744, (-4006852864595895 : ℚ) / 1152921504606846976⟩, ⟨(-1096048059153225 : ℚ) / 288230376151711744, (-3958000295045553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg7Trace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
