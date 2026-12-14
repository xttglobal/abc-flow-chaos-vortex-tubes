/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState101
import ABCFlow.Leg3Data.Q3TangentState100
import ABCFlow.Leg3Trace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-203053391909373 : ℚ) / 1152921504606846976, (-181756523038491 : ℚ) / 1152921504606846976⟩, ⟨(-59718211969821 : ℚ) / 72057594037927936, (-436061463418591 : ℚ) / 576460752303423488⟩, ⟨(-126560254373415 : ℚ) / 144115188075855872, (-930862695634575 : ℚ) / 1152921504606846976⟩], ![⟨(-186602156729555 : ℚ) / 288230376151711744, (-40246206643941 : ℚ) / 72057594037927936⟩, ⟨(-3917442479213523 : ℚ) / 1152921504606846976, (-3558732384019277 : ℚ) / 1152921504606846976⟩, ⟨(-2016980960220665 : ℚ) / 576460752303423488, (-3686784783196487 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg3Trace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
