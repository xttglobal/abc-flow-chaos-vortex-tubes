/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState59
import ABCFlow.N0ReturnData.Q2TangentState58
import ABCFlow.N0ReturnTrace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(556009552281951 : ℚ) / 1152921504606846976, (615860497662001 : ℚ) / 1152921504606846976⟩, ⟨(-274647147596513 : ℚ) / 576460752303423488, (-122321511594561 : ℚ) / 288230376151711744⟩, ⟨(214055822776415 : ℚ) / 576460752303423488, (475890727502763 : ℚ) / 1152921504606846976⟩], ![⟨(1527208557025121 : ℚ) / 576460752303423488, (106110761054069 : ℚ) / 36028797018963968⟩, ⟨(-3461768181385585 : ℚ) / 1152921504606846976, (-3124164041168759 : ℚ) / 1152921504606846976⟩, ⟨(2356892730461127 : ℚ) / 1152921504606846976, (2679277920732163 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.N0ReturnTrace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
