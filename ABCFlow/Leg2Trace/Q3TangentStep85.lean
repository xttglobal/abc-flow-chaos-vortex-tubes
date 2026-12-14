/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState86
import ABCFlow.Leg2Data.Q3TangentState85
import ABCFlow.Leg2Trace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(5663385537481 : ℚ) / 144115188075855872, (3986114475203 : ℚ) / 72057594037927936⟩, ⟨(-49899689698021 : ℚ) / 144115188075855872, (-175854842499481 : ℚ) / 576460752303423488⟩, ⟨(-447720877699749 : ℚ) / 1152921504606846976, (-398652361670855 : ℚ) / 1152921504606846976⟩], ![⟨(48407362347249 : ℚ) / 576460752303423488, (86189039283755 : ℚ) / 576460752303423488⟩, ⟨(-410762636689295 : ℚ) / 288230376151711744, (-182755200911597 : ℚ) / 144115188075855872⟩, ⟨(-396231962729683 : ℚ) / 288230376151711744, (-689443778228817 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg2Trace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
