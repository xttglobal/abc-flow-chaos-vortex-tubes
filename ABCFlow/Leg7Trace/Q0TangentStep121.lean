/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState122
import ABCFlow.Leg7Data.Q0TangentState121
import ABCFlow.Leg7Trace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(123747158021481 : ℚ) / 576460752303423488, (148306185830557 : ℚ) / 576460752303423488⟩, ⟨(62248264323545 : ℚ) / 1152921504606846976, (121120280145747 : ℚ) / 1152921504606846976⟩, ⟨(-201471503043149 : ℚ) / 576460752303423488, (-89993339533731 : ℚ) / 288230376151711744⟩], ![⟨(532302973279575 : ℚ) / 576460752303423488, (1289156065242041 : ℚ) / 1152921504606846976⟩, ⟨(376545111199815 : ℚ) / 1152921504606846976, (158711022008345 : ℚ) / 288230376151711744⟩, ⟨(-1669286886727587 : ℚ) / 1152921504606846976, (-723666377428027 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg7Trace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
