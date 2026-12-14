/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState98
import ABCFlow.Leg3Data.Q0TangentState97
import ABCFlow.Leg3Trace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-226128726957217 : ℚ) / 1152921504606846976, (-1674818823903 : ℚ) / 9007199254740992⟩, ⟨(-1067040344057237 : ℚ) / 1152921504606846976, (-1047870321125691 : ℚ) / 1152921504606846976⟩, ⟨(-557480912462241 : ℚ) / 576460752303423488, (-544863193617751 : ℚ) / 576460752303423488⟩], ![⟨(-854484891163511 : ℚ) / 1152921504606846976, (-51132639835891 : ℚ) / 72057594037927936⟩, ⟨(-4316989139806715 : ℚ) / 1152921504606846976, (-4218355258071655 : ℚ) / 1152921504606846976⟩, ⟨(-4384243381806737 : ℚ) / 1152921504606846976, (-4254735309557987 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg3Trace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
