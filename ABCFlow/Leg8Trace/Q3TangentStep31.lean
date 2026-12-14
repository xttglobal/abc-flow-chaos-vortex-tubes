/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState32
import ABCFlow.Leg8Data.Q3TangentState31
import ABCFlow.Leg8Trace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10898150489723 : ℚ) / 1152921504606846976, (6255485064443 : ℚ) / 576460752303423488⟩, ⟨(-549060403649 : ℚ) / 144115188075855872, (-3496523771281 : ℚ) / 1152921504606846976⟩, ⟨(4249927834233 : ℚ) / 576460752303423488, (9524503691199 : ℚ) / 1152921504606846976⟩], ![⟨(21910182318023 : ℚ) / 1152921504606846976, (32039660167275 : ℚ) / 1152921504606846976⟩, ⟨(-194973211980813 : ℚ) / 288230376151711744, (-765013651517063 : ℚ) / 1152921504606846976⟩, ⟨(-174855637727577 : ℚ) / 288230376151711744, (-692136941833417 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg8Trace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
