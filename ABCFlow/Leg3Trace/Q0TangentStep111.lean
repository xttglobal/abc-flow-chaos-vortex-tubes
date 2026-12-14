/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState112
import ABCFlow.Leg3Data.Q0TangentState111
import ABCFlow.Leg3Trace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(28363123073637 : ℚ) / 1152921504606846976, (44746228243137 : ℚ) / 1152921504606846976⟩, ⟨(-249188088680929 : ℚ) / 1152921504606846976, (-208450784281661 : ℚ) / 1152921504606846976⟩, ⟨(-313899077989761 : ℚ) / 1152921504606846976, (-35095679200323 : ℚ) / 144115188075855872⟩], ![⟨(112198344324527 : ℚ) / 576460752303423488, (146473418018719 : ℚ) / 576460752303423488⟩, ⟨(-502801729250447 : ℚ) / 576460752303423488, (-826165546546613 : ℚ) / 1152921504606846976⟩, ⟨(-1271066533161183 : ℚ) / 1152921504606846976, (-1140014216812287 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg3Trace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
