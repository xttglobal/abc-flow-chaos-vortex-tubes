/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState19
import ABCFlow.Leg6Data.Q3TangentState18
import ABCFlow.Leg6Trace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(-17969259012841 : ℚ) / 1152921504606846976, (-17748184326553 : ℚ) / 1152921504606846976⟩, ⟨(-23548353328583 : ℚ) / 1152921504606846976, (-11039842538475 : ℚ) / 576460752303423488⟩, ⟨(-327688450955 : ℚ) / 144115188075855872, (-823914096481 : ℚ) / 576460752303423488⟩], ![⟨(-41711826860681 : ℚ) / 288230376151711744, (-148139183689511 : ℚ) / 1152921504606846976⟩, ⟨(318523848559015 : ℚ) / 1152921504606846976, (362920345418645 : ℚ) / 1152921504606846976⟩, ⟨(215481408715197 : ℚ) / 576460752303423488, (489974998667211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg6Trace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
