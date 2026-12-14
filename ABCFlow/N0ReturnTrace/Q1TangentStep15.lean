/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState16
import ABCFlow.N0ReturnData.Q1TangentState15
import ABCFlow.N0ReturnTrace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1218406924697 : ℚ) / 1152921504606846976, (1440914419079 : ℚ) / 1152921504606846976⟩, ⟨(-654000640669 : ℚ) / 1152921504606846976, (-530071462185 : ℚ) / 1152921504606846976⟩, ⟨(1747020046229 : ℚ) / 1152921504606846976, (470737001701 : ℚ) / 288230376151711744⟩], ![⟨(-146369048977203 : ℚ) / 1152921504606846976, (-126681813713743 : ℚ) / 1152921504606846976⟩, ⟨(-202135233722953 : ℚ) / 576460752303423488, (-377451820430397 : ℚ) / 1152921504606846976⟩, ⟨(-370876264293615 : ℚ) / 1152921504606846976, (-343217560111627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.N0ReturnTrace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
