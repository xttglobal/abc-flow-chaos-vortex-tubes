/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState75
import ABCFlow.Leg7Data.Q1TangentState74
import ABCFlow.Leg7Trace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(64625585690819 : ℚ) / 288230376151711744, (294052620064427 : ℚ) / 1152921504606846976⟩, ⟨(-148133509731223 : ℚ) / 576460752303423488, (-265945607794641 : ℚ) / 1152921504606846976⟩, ⟨(-7172596895673 : ℚ) / 288230376151711744, (21785966225959 : ℚ) / 1152921504606846976⟩], ![⟨(1107911473300439 : ℚ) / 1152921504606846976, (329933761804169 : ℚ) / 288230376151711744⟩, ⟨(-811527561170479 : ℚ) / 576460752303423488, (-1418029061726749 : ℚ) / 1152921504606846976⟩, ⟨(171782970376149 : ℚ) / 576460752303423488, (593005293865855 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg7Trace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
