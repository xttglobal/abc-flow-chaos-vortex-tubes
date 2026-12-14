/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState62
import ABCFlow.Leg3Data.Q0TangentState61
import ABCFlow.Leg3Trace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(591255727778209 : ℚ) / 1152921504606846976, (309766605423121 : ℚ) / 576460752303423488⟩, ⟨(-72020215927103 : ℚ) / 144115188075855872, (-271406477493749 : ℚ) / 576460752303423488⟩, ⟨(455054482523705 : ℚ) / 1152921504606846976, (475884445689713 : ℚ) / 1152921504606846976⟩], ![⟨(3650911767693057 : ℚ) / 1152921504606846976, (1915515049634101 : ℚ) / 576460752303423488⟩, ⟨(-995055228044845 : ℚ) / 288230376151711744, (-3772754652289481 : ℚ) / 1152921504606846976⟩, ⟨(370918699683931 : ℚ) / 144115188075855872, (1576415344614701 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg3Trace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
