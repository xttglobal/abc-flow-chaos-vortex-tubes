/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState83
import ABCFlow.Leg3Data.Q0TangentState82
import ABCFlow.Leg3Trace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(22074470300029 : ℚ) / 288230376151711744, (50079886298719 : ℚ) / 576460752303423488⟩, ⟨(-16306381582041 : ℚ) / 72057594037927936, (-235868486229607 : ℚ) / 1152921504606846976⟩, ⟨(-147280612960763 : ℚ) / 576460752303423488, (-260381120237085 : ℚ) / 1152921504606846976⟩], ![⟨(292783977176763 : ℚ) / 1152921504606846976, (88505046481105 : ℚ) / 288230376151711744⟩, ⟨(-592482482770673 : ℚ) / 576460752303423488, (-547477491577835 : ℚ) / 576460752303423488⟩, ⟨(-505852060031245 : ℚ) / 576460752303423488, (-856376083271563 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg3Trace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
