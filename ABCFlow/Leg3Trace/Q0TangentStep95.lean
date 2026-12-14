/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState96
import ABCFlow.Leg3Data.Q0TangentState95
import ABCFlow.Leg3Trace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-212195578806067 : ℚ) / 1152921504606846976, (-46619834274731 : ℚ) / 288230376151711744⟩, ⟨(-1062924405841125 : ℚ) / 1152921504606846976, (-248693920649451 : ℚ) / 288230376151711744⟩, ⟨(-1098184609290475 : ℚ) / 1152921504606846976, (-1027472452506337 : ℚ) / 1152921504606846976⟩], ![⟨(-831164385420949 : ℚ) / 1152921504606846976, (-92400797616809 : ℚ) / 144115188075855872⟩, ⟨(-4303664035842525 : ℚ) / 1152921504606846976, (-2005858592874637 : ℚ) / 576460752303423488⟩, ⟨(-2154335925735975 : ℚ) / 576460752303423488, (-31236663506077 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg3Trace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
