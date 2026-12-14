/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState111
import ABCFlow.N0ReturnData.Q2TangentState110
import ABCFlow.N0ReturnTrace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(16799190796489 : ℚ) / 1152921504606846976, (36451733524069 : ℚ) / 1152921504606846976⟩, ⟨(-39901455272037 : ℚ) / 144115188075855872, (-269230576629163 : ℚ) / 1152921504606846976⟩, ⟨(-384438628746733 : ℚ) / 1152921504606846976, (-42516935235545 : ℚ) / 144115188075855872⟩], ![⟨(86365324198815 : ℚ) / 576460752303423488, (122627533716385 : ℚ) / 576460752303423488⟩, ⟨(-1157873940836861 : ℚ) / 1152921504606846976, (-963387190693867 : ℚ) / 1152921504606846976⟩, ⟨(-1381022327063797 : ℚ) / 1152921504606846976, (-611548836705993 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.N0ReturnTrace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
