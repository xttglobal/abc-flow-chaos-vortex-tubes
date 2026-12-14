/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState47
import ABCFlow.Leg4Data.Q3TangentState46
import ABCFlow.Leg4Trace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(78794668410819 : ℚ) / 1152921504606846976, (46205557880019 : ℚ) / 576460752303423488⟩, ⟨(-64633023221027 : ℚ) / 1152921504606846976, (-53718242178483 : ℚ) / 1152921504606846976⟩, ⟨(1732425524399 : ℚ) / 36028797018963968, (65625069343977 : ℚ) / 1152921504606846976⟩], ![⟨(100703814612047 : ℚ) / 288230376151711744, (239082535401481 : ℚ) / 576460752303423488⟩, ⟨(-222362811218729 : ℚ) / 288230376151711744, (-851066489374121 : ℚ) / 1152921504606846976⟩, ⟨(-54181179027533 : ℚ) / 288230376151711744, (-8066428478817 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg4Trace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
