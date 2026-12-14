/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState54
import ABCFlow.Leg8Data.Q2TangentState53
import ABCFlow.Leg8Trace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(19134201246335 : ℚ) / 72057594037927936, (88920386239933 : ℚ) / 288230376151711744⟩, ⟨(-36306377738895 : ℚ) / 144115188075855872, (-245109643006907 : ℚ) / 1152921504606846976⟩, ⟨(228499842328963 : ℚ) / 1152921504606846976, (33465652502219 : ℚ) / 144115188075855872⟩], ![⟨(780145188812049 : ℚ) / 576460752303423488, (113966523407517 : ℚ) / 72057594037927936⟩, ⟨(-975701495356919 : ℚ) / 576460752303423488, (-215153138312891 : ℚ) / 144115188075855872⟩, ⟨(927025857805859 : ℚ) / 1152921504606846976, (1177729121853965 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg8Trace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
