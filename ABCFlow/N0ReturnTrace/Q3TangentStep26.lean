/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState27
import ABCFlow.N0ReturnData.Q3TangentState26
import ABCFlow.N0ReturnTrace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5312387898885 : ℚ) / 1152921504606846976, (1510716331933 : ℚ) / 288230376151711744⟩, ⟨(-618768946067 : ℚ) / 576460752303423488, (-950772002589 : ℚ) / 1152921504606846976⟩, ⟨(2371280529823 : ℚ) / 576460752303423488, (5246177253333 : ℚ) / 1152921504606846976⟩], ![⟨(-19196548338525 : ℚ) / 1152921504606846976, (-1413499817125 : ℚ) / 144115188075855872⟩, ⟨(-693425889435091 : ℚ) / 1152921504606846976, (-669295447908563 : ℚ) / 1152921504606846976⟩, ⟨(-161100393944509 : ℚ) / 288230376151711744, (-9737401716201 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.N0ReturnTrace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
