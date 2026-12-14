/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState107
import ABCFlow.Leg8Data.Q2TangentState106
import ABCFlow.Leg8Trace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-9473297084613 : ℚ) / 144115188075855872, (-46130084071709 : ℚ) / 1152921504606846976⟩, ⟨(-594401676236947 : ℚ) / 1152921504606846976, (-509760084091125 : ℚ) / 1152921504606846976⟩, ⟨(-654938689522183 : ℚ) / 1152921504606846976, (-567170380037163 : ℚ) / 1152921504606846976⟩], ![⟨(-142410339023095 : ℚ) / 1152921504606846976, (-37546595629969 : ℚ) / 1152921504606846976⟩, ⟨(-2041153572713825 : ℚ) / 1152921504606846976, (-1741033105389611 : ℚ) / 1152921504606846976⟩, ⟨(-543621485256615 : ℚ) / 288230376151711744, (-936775134719969 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg8Trace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
