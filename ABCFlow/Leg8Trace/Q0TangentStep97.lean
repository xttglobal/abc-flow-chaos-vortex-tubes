/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState98
import ABCFlow.Leg8Data.Q0TangentState97
import ABCFlow.Leg8Trace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-275740857725857 : ℚ) / 1152921504606846976, (-8189516373011 : ℚ) / 36028797018963968⟩, ⟨(-1295888386256913 : ℚ) / 1152921504606846976, (-1269923828936649 : ℚ) / 1152921504606846976⟩, ⟨(-1352592011376719 : ℚ) / 1152921504606846976, (-1324037059675737 : ℚ) / 1152921504606846976⟩], ![⟨(-868111094862929 : ℚ) / 1152921504606846976, (-833230075754223 : ℚ) / 1152921504606846976⟩, ⟨(-4377289063563017 : ℚ) / 1152921504606846976, (-4265171020073599 : ℚ) / 1152921504606846976⟩, ⟨(-4437569223052341 : ℚ) / 1152921504606846976, (-4312926093687305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg8Trace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
