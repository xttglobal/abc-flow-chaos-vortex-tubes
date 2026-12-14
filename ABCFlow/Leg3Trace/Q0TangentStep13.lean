/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState14
import ABCFlow.Leg3Data.Q0TangentState13
import ABCFlow.Leg3Trace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(43056116105 : ℚ) / 72057594037927936, (869983866753 : ℚ) / 1152921504606846976⟩, ⟨(-396628579843 : ℚ) / 576460752303423488, (-658470131553 : ℚ) / 1152921504606846976⟩, ⟨(83375531157 : ℚ) / 72057594037927936, (707381228349 : ℚ) / 576460752303423488⟩], ![⟨(-46919170436659 : ℚ) / 288230376151711744, (-20525477994401 : ℚ) / 144115188075855872⟩, ⟨(-5483955124839 : ℚ) / 18014398509481984, (-162052246288159 : ℚ) / 576460752303423488⟩, ⟨(-315962773839607 : ℚ) / 1152921504606846976, (-287743459623053 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg3Trace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
