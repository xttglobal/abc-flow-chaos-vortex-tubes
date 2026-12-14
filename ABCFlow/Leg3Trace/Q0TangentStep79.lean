/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState80
import ABCFlow.Leg3Data.Q0TangentState79
import ABCFlow.Leg3Trace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(119874157499315 : ℚ) / 1152921504606846976, (65662981521375 : ℚ) / 576460752303423488⟩, ⟨(-202285309663235 : ℚ) / 1152921504606846976, (-95908362659847 : ℚ) / 576460752303423488⟩, ⟨(-99720070980591 : ℚ) / 576460752303423488, (-10633826390959 : ℚ) / 72057594037927936⟩], ![⟨(459033674506413 : ℚ) / 1152921504606846976, (267213467219085 : ℚ) / 576460752303423488⟩, ⟨(-503971053470561 : ℚ) / 576460752303423488, (-987795000010575 : ℚ) / 1152921504606846976⟩, ⟨(-586949279187231 : ℚ) / 1152921504606846976, (-221783475012051 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg3Trace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
