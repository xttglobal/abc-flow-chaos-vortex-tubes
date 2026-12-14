/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState43
import ABCFlow.Leg6Data.Q2TangentState42
import ABCFlow.Leg6Trace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(13782417042067 : ℚ) / 1152921504606846976, (14760639887425 : ℚ) / 1152921504606846976⟩, ⟨(-23821482430783 : ℚ) / 1152921504606846976, (-22970723084123 : ℚ) / 1152921504606846976⟩, ⟨(864141611411 : ℚ) / 144115188075855872, (4395922105819 : ℚ) / 576460752303423488⟩], ![⟨(80650512184315 : ℚ) / 576460752303423488, (176070073731615 : ℚ) / 1152921504606846976⟩, ⟨(88624176120179 : ℚ) / 576460752303423488, (120433455640425 : ℚ) / 576460752303423488⟩, ⟨(579701143183221 : ℚ) / 1152921504606846976, (623021362992777 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg6Trace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
