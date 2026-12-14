/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState92
import ABCFlow.Leg4Data.Q2TangentState91
import ABCFlow.Leg4Trace.Q2Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-30355876157569 : ℚ) / 576460752303423488, (-29518813119491 : ℚ) / 1152921504606846976⟩, ⟨(-369998328720455 : ℚ) / 576460752303423488, (-650640377064635 : ℚ) / 1152921504606846976⟩, ⟨(-97403971037815 : ℚ) / 144115188075855872, (-694605324819613 : ℚ) / 1152921504606846976⟩], ![⟨(-260749233652701 : ℚ) / 1152921504606846976, (-79578012812441 : ℚ) / 576460752303423488⟩, ⟨(-2613718128989079 : ℚ) / 1152921504606846976, (-2294925128078581 : ℚ) / 1152921504606846976⟩, ⟨(-161531244172495 : ℚ) / 72057594037927936, (-2270588779801271 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg4Trace.Q2.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
