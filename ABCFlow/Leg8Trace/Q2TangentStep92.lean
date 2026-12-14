/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState93
import ABCFlow.Leg8Data.Q2TangentState92
import ABCFlow.Leg8Trace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-85234695462685 : ℚ) / 576460752303423488, (-32876445957621 : ℚ) / 288230376151711744⟩, ⟨(-130057035371 : ℚ) / 140737488355328, (-959075839509973 : ℚ) / 1152921504606846976⟩, ⟨(-1100334927914711 : ℚ) / 1152921504606846976, (-249228439644515 : ℚ) / 288230376151711744⟩], ![⟨(-603534027007685 : ℚ) / 1152921504606846976, (-481668098383995 : ℚ) / 1152921504606846976⟩, ⟨(-3649490432344205 : ℚ) / 1152921504606846976, (-3277446576395661 : ℚ) / 1152921504606846976⟩, ⟨(-3603889728198885 : ℚ) / 1152921504606846976, (-3231554051685267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg8Trace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
