/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState8
import ABCFlow.Leg3Data.Q0TangentState7
import ABCFlow.Leg3Trace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-317407590879 : ℚ) / 1152921504606846976, (-85713516917 : ℚ) / 576460752303423488⟩, ⟨(-1609090890435 : ℚ) / 1152921504606846976, (-1491485304885 : ℚ) / 1152921504606846976⟩, ⟨(259153491223 : ℚ) / 288230376151711744, (1112337813117 : ℚ) / 1152921504606846976⟩], ![⟨(-333486588294159 : ℚ) / 1152921504606846976, (-310961907707445 : ℚ) / 1152921504606846976⟩, ⟨(-178570151090219 : ℚ) / 1152921504606846976, (-138294274152747 : ℚ) / 1152921504606846976⟩, ⟨(-2287933408351 : ℚ) / 18014398509481984, (-59825217230451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg3Trace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
