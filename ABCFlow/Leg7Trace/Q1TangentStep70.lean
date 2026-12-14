/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState71
import ABCFlow.Leg7Data.Q1TangentState70
import ABCFlow.Leg7Trace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(407328814880185 : ℚ) / 1152921504606846976, (233941644995889 : ℚ) / 576460752303423488⟩, ⟨(-226881164657209 : ℚ) / 576460752303423488, (-198107236728235 : ℚ) / 576460752303423488⟩, ⟨(22213955544823 : ℚ) / 144115188075855872, (123233097075583 : ℚ) / 576460752303423488⟩], ![⟨(493787990922065 : ℚ) / 288230376151711744, (1165681244094733 : ℚ) / 576460752303423488⟩, ⟨(-1312351004613797 : ℚ) / 576460752303423488, (-2267108087300281 : ℚ) / 1152921504606846976⟩, ⟨(683274394031483 : ℚ) / 576460752303423488, (1722654484039303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg7Trace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
