/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState22
import ABCFlow.Leg3Data.Q3TangentState21
import ABCFlow.Leg3Trace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(2458836298741 : ℚ) / 1152921504606846976, (1392971790611 : ℚ) / 576460752303423488⟩, ⟨(-326658735875 : ℚ) / 1152921504606846976, (-292149659519 : ℚ) / 1152921504606846976⟩, ⟨(2530222861495 : ℚ) / 1152921504606846976, (2782050686565 : ℚ) / 1152921504606846976⟩], ![⟨(-7846506495241 : ℚ) / 144115188075855872, (-52157614480217 : ℚ) / 1152921504606846976⟩, ⟨(-71102342647383 : ℚ) / 144115188075855872, (-67634109556879 : ℚ) / 144115188075855872⟩, ⟨(-532386471599125 : ℚ) / 1152921504606846976, (-126414248374701 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg3Trace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
