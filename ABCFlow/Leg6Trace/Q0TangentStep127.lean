/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState128
import ABCFlow.Leg6Data.Q0TangentState127
import ABCFlow.Leg6Trace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(-416493226309619 : ℚ) / 576460752303423488, (-373567497771715 : ℚ) / 576460752303423488⟩, ⟨(694610517351985 : ℚ) / 1152921504606846976, (772879429722293 : ℚ) / 1152921504606846976⟩, ⟨(-134298683165483 : ℚ) / 288230376151711744, (-221300840927019 : ℚ) / 576460752303423488⟩], ![⟨(1535510880954583 : ℚ) / 576460752303423488, (3509580301693045 : ℚ) / 1152921504606846976⟩, ⟨(-979432801672635 : ℚ) / 288230376151711744, (-3489388762189731 : ℚ) / 1152921504606846976⟩, ⟨(2532913904111077 : ℚ) / 1152921504606846976, (366249701830777 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg6Trace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
