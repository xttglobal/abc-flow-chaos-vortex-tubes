/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState139
import ABCFlow.Leg6Data.Q3TangentState138
import ABCFlow.Leg6Trace.Q3Step138

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step138 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step138
  inputBox := box138
  outputBox := box139
  tubeBox := ![![⟨(-275229341169673 : ℚ) / 1152921504606846976, (-125130061046361 : ℚ) / 576460752303423488⟩, ⟨(82090630252725 : ℚ) / 288230376151711744, (338218331330067 : ℚ) / 1152921504606846976⟩, ⟨(121672093020775 : ℚ) / 576460752303423488, (4653225826737 : ℚ) / 18014398509481984⟩], ![⟨(595835252650163 : ℚ) / 1152921504606846976, (363270536307873 : ℚ) / 576460752303423488⟩, ⟨(-1294434997343067 : ℚ) / 1152921504606846976, (-1209471126041779 : ℚ) / 1152921504606846976⟩, ⟨(-316965353139459 : ℚ) / 1152921504606846976, (-123199838240421 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step138_accepted : step138.check = true := by
  apply step138.check_of_parts ABCFlow.Leg6Trace.Q3.step138_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
