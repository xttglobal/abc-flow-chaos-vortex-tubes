/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState48
import ABCFlow.Leg7Data.Q2TangentState47
import ABCFlow.Leg7Trace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(26901046097787 : ℚ) / 288230376151711744, (126133797315949 : ℚ) / 1152921504606846976⟩, ⟨(-44271921246081 : ℚ) / 576460752303423488, (-73638423498667 : ℚ) / 1152921504606846976⟩, ⟨(37477362244515 : ℚ) / 576460752303423488, (88683159504925 : ℚ) / 1152921504606846976⟩], ![⟨(136677477672133 : ℚ) / 288230376151711744, (647589914619081 : ℚ) / 1152921504606846976⟩, ⟨(-1074769657415623 : ℚ) / 1152921504606846976, (-254124454465719 : ℚ) / 288230376151711744⟩, ⟨(-167032438471805 : ℚ) / 1152921504606846976, (-28286771785635 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg7Trace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
