/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState92
import ABCFlow.Leg8Data.Q3TangentState91
import ABCFlow.Leg8Trace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-66450612987161 : ℚ) / 576460752303423488, (-94039432068737 : ℚ) / 1152921504606846976⟩, ⟨(-120410673731771 : ℚ) / 144115188075855872, (-13401671195105 : ℚ) / 18014398509481984⟩, ⟨(-125056777775863 : ℚ) / 144115188075855872, (-449355769341949 : ℚ) / 576460752303423488⟩], ![⟨(-245800778160395 : ℚ) / 576460752303423488, (-92600182689841 : ℚ) / 288230376151711744⟩, ⟨(-830988524451755 : ℚ) / 288230376151711744, (-369354552915207 : ℚ) / 144115188075855872⟩, ⟨(-3276691870534663 : ℚ) / 1152921504606846976, (-181879280492519 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg8Trace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
