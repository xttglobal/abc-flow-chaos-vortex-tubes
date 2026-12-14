/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState93
import ABCFlow.Leg8Data.Q1TangentState92
import ABCFlow.Leg8Trace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-10665767684437 : ℚ) / 72057594037927936, (-32929563603781 : ℚ) / 288230376151711744⟩, ⟨(-33291955724649 : ℚ) / 36028797018963968, (-239767743949017 : ℚ) / 288230376151711744⟩, ⟨(-1100189237677827 : ℚ) / 1152921504606846976, (-996884221900845 : ℚ) / 1152921504606846976⟩], ![⟨(-601647639370003 : ℚ) / 1152921504606846976, (-480411203447983 : ℚ) / 1152921504606846976⟩, ⟨(-3634553950796719 : ℚ) / 1152921504606846976, (-3264255197345177 : ℚ) / 1152921504606846976⟩, ⟨(-897126645075151 : ℚ) / 288230376151711744, (-1609006463964699 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg8Trace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
