/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState113
import ABCFlow.Leg8Data.Q2TangentState112
import ABCFlow.Leg8Trace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(52947721777633 : ℚ) / 1152921504606846976, (9066316802615 : ℚ) / 144115188075855872⟩, ⟨(-257940965600065 : ℚ) / 1152921504606846976, (-211850687605405 : ℚ) / 1152921504606846976⟩, ⟨(-174854075302935 : ℚ) / 576460752303423488, (-316895969710617 : ℚ) / 1152921504606846976⟩], ![⟨(292573038602399 : ℚ) / 1152921504606846976, (182026882667901 : ℚ) / 576460752303423488⟩, ⟨(-433940598230103 : ℚ) / 576460752303423488, (-693963135228473 : ℚ) / 1152921504606846976⟩, ⟨(-602478190901671 : ℚ) / 576460752303423488, (-548422235151011 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg8Trace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
