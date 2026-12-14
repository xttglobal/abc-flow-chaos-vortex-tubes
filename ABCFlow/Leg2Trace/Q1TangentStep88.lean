/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState89
import ABCFlow.Leg2Data.Q1TangentState88
import ABCFlow.Leg2Trace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-1583836439023 : ℚ) / 72057594037927936, (849741146171 : ℚ) / 576460752303423488⟩, ⟨(-588831681716925 : ℚ) / 1152921504606846976, (-258143633615561 : ℚ) / 576460752303423488⟩, ⟨(-19731502368339 : ℚ) / 36028797018963968, (-562300511199625 : ℚ) / 1152921504606846976⟩], ![⟨(-41442917380659 : ℚ) / 288230376151711744, (-33374831238341 : ℚ) / 576460752303423488⟩, ⟨(-1165979800491977 : ℚ) / 576460752303423488, (-2050085418965719 : ℚ) / 1152921504606846976⟩, ⟨(-286663687991201 : ℚ) / 144115188075855872, (-2010828730820005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg2Trace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
