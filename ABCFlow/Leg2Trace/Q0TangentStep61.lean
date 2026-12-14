/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState62
import ABCFlow.Leg2Data.Q0TangentState61
import ABCFlow.Leg2Trace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(313036408883405 : ℚ) / 576460752303423488, (327160001253855 : ℚ) / 576460752303423488⟩, ⟨(-608864670603525 : ℚ) / 1152921504606846976, (-71887479266289 : ℚ) / 144115188075855872⟩, ⟨(480574821978879 : ℚ) / 1152921504606846976, (15658778951873 : ℚ) / 36028797018963968⟩], ![⟨(3666109912211821 : ℚ) / 1152921504606846976, (1918135821105487 : ℚ) / 576460752303423488⟩, ⟨(-249333744571585 : ℚ) / 72057594037927936, (-3790885326430591 : ℚ) / 1152921504606846976⟩, ⟨(2977198556201273 : ℚ) / 1152921504606846976, (3153840748613847 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg2Trace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
