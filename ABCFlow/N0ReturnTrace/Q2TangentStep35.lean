/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState36
import ABCFlow.N0ReturnData.Q2TangentState35
import ABCFlow.N0ReturnTrace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(9031098434825 : ℚ) / 576460752303423488, (1305906414159 : ℚ) / 72057594037927936⟩, ⟨(-9751864484781 : ℚ) / 1152921504606846976, (-496056896533 : ℚ) / 72057594037927936⟩, ⟨(6473487033163 : ℚ) / 576460752303423488, (7377558083805 : ℚ) / 576460752303423488⟩], ![⟨(69617798802793 : ℚ) / 1152921504606846976, (86103750270311 : ℚ) / 1152921504606846976⟩, ⟨(-12487975166369 : ℚ) / 18014398509481984, (-793242688576567 : ℚ) / 1152921504606846976⟩, ⟨(-671545404618131 : ℚ) / 1152921504606846976, (-654805759981671 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.N0ReturnTrace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
