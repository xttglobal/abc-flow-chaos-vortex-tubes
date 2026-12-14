/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState88
import ABCFlow.Leg3Data.Q2TangentState87
import ABCFlow.Leg3Trace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(4847922531659 : ℚ) / 1152921504606846976, (6765553613705 : ℚ) / 288230376151711744⟩, ⟨(-240249829263887 : ℚ) / 576460752303423488, (-421121104122755 : ℚ) / 1152921504606846976⟩, ⟨(-262162352207541 : ℚ) / 576460752303423488, (-7293920028519 : ℚ) / 18014398509481984⟩], ![⟨(-54438131457335 : ℚ) / 1152921504606846976, (34284918690229 : ℚ) / 1152921504606846976⟩, ⟨(-126780134325413 : ℚ) / 72057594037927936, (-1786528944829321 : ℚ) / 1152921504606846976⟩, ⟨(-1991245533953089 : ℚ) / 1152921504606846976, (-1741454755441623 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg3Trace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
