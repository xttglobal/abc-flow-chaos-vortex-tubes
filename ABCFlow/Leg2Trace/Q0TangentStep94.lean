/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState95
import ABCFlow.Leg2Data.Q0TangentState94
import ABCFlow.Leg2Trace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-207833756598443 : ℚ) / 1152921504606846976, (-176792009902751 : ℚ) / 1152921504606846976⟩, ⟨(-270365516058867 : ℚ) / 288230376151711744, (-997230238619419 : ℚ) / 1152921504606846976⟩, ⟨(-139339838903029 : ℚ) / 144115188075855872, (-514887046920081 : ℚ) / 576460752303423488⟩], ![⟨(-786502300439779 : ℚ) / 1152921504606846976, (-679509828979323 : ℚ) / 1152921504606846976⟩, ⟨(-1041870650236377 : ℚ) / 288230376151711744, (-1914772204070541 : ℚ) / 576460752303423488⟩, ⟨(-4150395752550343 : ℚ) / 1152921504606846976, (-237561568974581 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg2Trace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
