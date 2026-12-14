/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState27
import ABCFlow.Leg7Data.Q3TangentState26
import ABCFlow.Leg7Trace.Q3Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5245819025483 : ℚ) / 1152921504606846976, (2977251708699 : ℚ) / 576460752303423488⟩, ⟨(-1184282428735 : ℚ) / 1152921504606846976, (-7198840381 : ℚ) / 9007199254740992⟩, ⟨(4673267246723 : ℚ) / 1152921504606846976, (1291370817319 : ℚ) / 288230376151711744⟩], ![⟨(-19725170069981 : ℚ) / 1152921504606846976, (-3008787161011 : ℚ) / 288230376151711744⟩, ⟨(-729957385359647 : ℚ) / 1152921504606846976, (-87720055852809 : ℚ) / 144115188075855872⟩, ⟨(-685378870172305 : ℚ) / 1152921504606846976, (-165049142047149 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg7Trace.Q3.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
