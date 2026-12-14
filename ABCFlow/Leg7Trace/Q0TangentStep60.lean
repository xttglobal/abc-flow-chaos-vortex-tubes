/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState61
import ABCFlow.Leg7Data.Q0TangentState60
import ABCFlow.Leg7Trace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(341434749116543 : ℚ) / 576460752303423488, (186702665465139 : ℚ) / 288230376151711744⟩, ⟨(-337842732624347 : ℚ) / 576460752303423488, (-609622452927003 : ℚ) / 1152921504606846976⟩, ⟨(263169822580619 : ℚ) / 576460752303423488, (577107918571773 : ℚ) / 1152921504606846976⟩], ![⟨(3639801459650579 : ℚ) / 1152921504606846976, (998630248713403 : ℚ) / 288230376151711744⟩, ⟨(-2042917971508203 : ℚ) / 576460752303423488, (-3723804205408587 : ℚ) / 1152921504606846976⟩, ⟨(1430604415829631 : ℚ) / 576460752303423488, (799847675955343 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg7Trace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
