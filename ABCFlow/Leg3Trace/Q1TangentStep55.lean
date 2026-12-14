/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState56
import ABCFlow.Leg3Data.Q1TangentState55
import ABCFlow.Leg3Trace.Q1Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(336560163437067 : ℚ) / 1152921504606846976, (12067142367149 : ℚ) / 36028797018963968⟩, ⟨(-163859735826041 : ℚ) / 576460752303423488, (-280479294988867 : ℚ) / 1152921504606846976⟩, ⟨(255737948244517 : ℚ) / 1152921504606846976, (295410246792163 : ℚ) / 1152921504606846976⟩], ![⟨(129537144575263 : ℚ) / 72057594037927936, (597477867059067 : ℚ) / 288230376151711744⟩, ⟨(-2469318145502257 : ℚ) / 1152921504606846976, (-2174093837675961 : ℚ) / 1152921504606846976⟩, ⟨(1429672307778765 : ℚ) / 1152921504606846976, (1728848680358525 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg3Trace.Q1.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
