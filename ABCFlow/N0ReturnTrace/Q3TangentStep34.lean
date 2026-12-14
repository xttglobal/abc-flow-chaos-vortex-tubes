/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState35
import ABCFlow.N0ReturnData.Q3TangentState34
import ABCFlow.N0ReturnTrace.Q3Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(15642669210251 : ℚ) / 1152921504606846976, (18063150902911 : ℚ) / 1152921504606846976⟩, ⟨(-7937629380703 : ℚ) / 1152921504606846976, (-6431127347329 : ℚ) / 1152921504606846976⟩, ⟨(11412439271565 : ℚ) / 1152921504606846976, (1618474331271 : ℚ) / 144115188075855872⟩], ![⟨(55673844821415 : ℚ) / 1152921504606846976, (70098368045363 : ℚ) / 1152921504606846976⟩, ⟨(-796279099795173 : ℚ) / 1152921504606846976, (-49275041324497 : ℚ) / 72057594037927936⟩, ⟨(-170794699513091 : ℚ) / 288230376151711744, (-671491093442427 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.N0ReturnTrace.Q3.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
