/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState141
import ABCFlow.Leg6Data.Q2TangentState140
import ABCFlow.Leg6Trace.Q2Step140

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step140 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step140
  inputBox := box140
  outputBox := box141
  tubeBox := ![![⟨(-235033500761329 : ℚ) / 1152921504606846976, (-214197042967767 : ℚ) / 1152921504606846976⟩, ⟨(87867330500767 : ℚ) / 288230376151711744, (377380743340973 : ℚ) / 1152921504606846976⟩, ⟨(347771301423193 : ℚ) / 1152921504606846976, (100857120646879 : ℚ) / 288230376151711744⟩], ![⟨(216147862917137 : ℚ) / 576460752303423488, (267219956792829 : ℚ) / 576460752303423488⟩, ⟨(-1251113120820485 : ℚ) / 1152921504606846976, (-605632703294469 : ℚ) / 576460752303423488⟩, ⟨(-159390558735233 : ℚ) / 288230376151711744, (-454925399145759 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step140_accepted : step140.check = true := by
  apply step140.check_of_parts ABCFlow.Leg6Trace.Q2.step140_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
