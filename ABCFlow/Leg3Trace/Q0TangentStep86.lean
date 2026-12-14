/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState87
import ABCFlow.Leg3Data.Q0TangentState86
import ABCFlow.Leg3Trace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(26053357146341 : ℚ) / 1152921504606846976, (11389291790123 : ℚ) / 288230376151711744⟩, ⟨(-26379685583541 : ℚ) / 72057594037927936, (-46326472567135 : ℚ) / 144115188075855872⟩, ⟨(-467600823435457 : ℚ) / 1152921504606846976, (-416390047874529 : ℚ) / 1152921504606846976⟩], ![⟨(14027950954155 : ℚ) / 576460752303423488, (108027387271911 : ℚ) / 1152921504606846976⟩, ⟨(-1786148491502829 : ℚ) / 1152921504606846976, (-789991787060129 : ℚ) / 576460752303423488⟩, ⟨(-108784394916407 : ℚ) / 72057594037927936, (-1518401402366371 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg3Trace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
