/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState122
import ABCFlow.Leg6Data.Q0TangentState121
import ABCFlow.Leg6Trace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(-1019363854936983 : ℚ) / 1152921504606846976, (-950267926503707 : ℚ) / 1152921504606846976⟩, ⟨(828054290782633 : ℚ) / 1152921504606846976, (451959559588745 : ℚ) / 576460752303423488⟩, ⟨(-769914523556435 : ℚ) / 1152921504606846976, (-720613947040381 : ℚ) / 1152921504606846976⟩], ![⟨(32622877589557 : ℚ) / 9007199254740992, (4497034800377817 : ℚ) / 1152921504606846976⟩, ⟨(-2367966853175125 : ℚ) / 576460752303423488, (-1097648899908849 : ℚ) / 288230376151711744⟩, ⟨(1676890660613069 : ℚ) / 576460752303423488, (3676837552090261 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg6Trace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
