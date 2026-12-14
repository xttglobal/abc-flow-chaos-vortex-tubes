/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState9
import ABCFlow.Leg7Data.Q0TangentState8
import ABCFlow.Leg7Trace.Q0Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-13504517489 : ℚ) / 72057594037927936, (-12138411201 : ℚ) / 576460752303423488⟩, ⟨(-1768250522957 : ℚ) / 1152921504606846976, (-804086047787 : ℚ) / 576460752303423488⟩, ⟨(1266392057197 : ℚ) / 1152921504606846976, (663458206703 : ℚ) / 576460752303423488⟩], ![⟨(-308559318908239 : ℚ) / 1152921504606846976, (-283583976161881 : ℚ) / 1152921504606846976⟩, ⟨(-103943128680625 : ℚ) / 576460752303423488, (-170999582199519 : ℚ) / 1152921504606846976⟩, ⟨(-22851373351271 : ℚ) / 144115188075855872, (-19298527185229 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg7Trace.Q0.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
