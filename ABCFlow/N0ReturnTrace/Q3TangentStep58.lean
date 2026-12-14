/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState59
import ABCFlow.N0ReturnData.Q3TangentState58
import ABCFlow.N0ReturnTrace.Q3Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(556042880526227 : ℚ) / 1152921504606846976, (76995990615561 : ℚ) / 144115188075855872⟩, ⟨(-137329085876745 : ℚ) / 288230376151711744, (-489250013833909 : ℚ) / 1152921504606846976⟩, ⟨(214064752058203 : ℚ) / 576460752303423488, (14874066013975 : ℚ) / 36028797018963968⟩], ![⟨(3062262446616655 : ℚ) / 1152921504606846976, (425580271116879 : ℚ) / 144115188075855872⟩, ⟨(-3469792501243593 : ℚ) / 1152921504606846976, (-3131034968630173 : ℚ) / 1152921504606846976⟩, ⟨(73825888895985 : ℚ) / 36028797018963968, (2685841753159491 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.N0ReturnTrace.Q3.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
