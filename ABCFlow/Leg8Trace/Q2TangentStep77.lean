/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState78
import ABCFlow.Leg8Data.Q2TangentState77
import ABCFlow.Leg8Trace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(171786038153755 : ℚ) / 1152921504606846976, (189453027023085 : ℚ) / 1152921504606846976⟩, ⟨(-229605040511687 : ℚ) / 1152921504606846976, (-14072574784321 : ℚ) / 72057594037927936⟩, ⟨(-174857307174849 : ℚ) / 1152921504606846976, (-138219752516873 : ℚ) / 1152921504606846976⟩], ![⟨(602211636902307 : ℚ) / 1152921504606846976, (351831662384239 : ℚ) / 576460752303423488⟩, ⟨(-268706710403325 : ℚ) / 288230376151711744, (-1010114736271551 : ℚ) / 1152921504606846976⟩, ⟨(-82396827945401 : ℚ) / 288230376151711744, (-21266899126831 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg8Trace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
