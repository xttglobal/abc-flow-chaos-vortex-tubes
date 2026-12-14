/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState107
import ABCFlow.Leg4Data.Q3TangentState106
import ABCFlow.Leg4Trace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-113587598557657 : ℚ) / 1152921504606846976, (-20903291149465 : ℚ) / 288230376151711744⟩, ⟨(-177889020151269 : ℚ) / 288230376151711744, (-615800549669305 : ℚ) / 1152921504606846976⟩, ⟨(-772535786714645 : ℚ) / 1152921504606846976, (-336956621257519 : ℚ) / 576460752303423488⟩], ![⟨(-150216549195261 : ℚ) / 576460752303423488, (-23567604926381 : ℚ) / 144115188075855872⟩, ⟨(-2498495513946733 : ℚ) / 1152921504606846976, (-1074171639906117 : ℚ) / 576460752303423488⟩, ⟨(-2635827021263313 : ℚ) / 1152921504606846976, (-2281962792437325 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg4Trace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
