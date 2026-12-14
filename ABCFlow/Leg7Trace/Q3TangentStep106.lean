/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState107
import ABCFlow.Leg7Data.Q3TangentState106
import ABCFlow.Leg7Trace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-109601163348051 : ℚ) / 1152921504606846976, (-75941793578865 : ℚ) / 1152921504606846976⟩, ⟨(-358592652098087 : ℚ) / 576460752303423488, (-154307475986497 : ℚ) / 288230376151711744⟩, ⟨(-391431169369683 : ℚ) / 576460752303423488, (-678654178103709 : ℚ) / 1152921504606846976⟩], ![⟨(-4128013794217 : ℚ) / 18014398509481984, (-8531909218873 : ℚ) / 72057594037927936⟩, ⟨(-647710229227249 : ℚ) / 288230376151711744, (-1108734169711455 : ℚ) / 576460752303423488⟩, ⟨(-682111899454017 : ℚ) / 288230376151711744, (-2348799448502637 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg7Trace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
