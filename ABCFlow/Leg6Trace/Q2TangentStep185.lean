/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState186
import ABCFlow.Leg6Data.Q2TangentState185
import ABCFlow.Leg6Trace.Q2Step185

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step185 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step185
  inputBox := box185
  outputBox := box186
  tubeBox := ![![⟨(-680359697271143 : ℚ) / 1152921504606846976, (-553060210331633 : ℚ) / 1152921504606846976⟩, ⟨(-470673151744559 : ℚ) / 1152921504606846976, (-21550501116385 : ℚ) / 72057594037927936⟩, ⟨(82276006881205 : ℚ) / 144115188075855872, (786351963817725 : ℚ) / 1152921504606846976⟩], ![⟨(1759733428037007 : ℚ) / 1152921504606846976, (2239484640781633 : ℚ) / 1152921504606846976⟩, ⟨(1187697149116765 : ℚ) / 1152921504606846976, (1652849388276071 : ℚ) / 1152921504606846976⟩, ⟨(-2516046596589279 : ℚ) / 1152921504606846976, (-2000882708710987 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step185_accepted : step185.check = true := by
  apply step185.check_of_parts ABCFlow.Leg6Trace.Q2.step185_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
