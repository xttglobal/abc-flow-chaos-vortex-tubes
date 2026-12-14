/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState89
import ABCFlow.Leg3Data.Q1TangentState88
import ABCFlow.Leg3Trace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-19774749280761 : ℚ) / 1152921504606846976, (5260317209177 : ℚ) / 1152921504606846976⟩, ⟨(-547209883214331 : ℚ) / 1152921504606846976, (-479706308627843 : ℚ) / 1152921504606846976⟩, ⟨(-587993085008253 : ℚ) / 1152921504606846976, (-32724313267205 : ℚ) / 72057594037927936⟩], ![⟨(-148498826898203 : ℚ) / 1152921504606846976, (-51677458281813 : ℚ) / 1152921504606846976⟩, ⟨(-35651514921291 : ℚ) / 18014398509481984, (-2005855977176517 : ℚ) / 1152921504606846976⟩, ⟨(-1122339336064501 : ℚ) / 576460752303423488, (-1967441942194801 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg3Trace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
