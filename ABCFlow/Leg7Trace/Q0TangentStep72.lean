/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState73
import ABCFlow.Leg7Data.Q0TangentState72
import ABCFlow.Leg7Trace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(320282907962329 : ℚ) / 1152921504606846976, (92052917167267 : ℚ) / 288230376151711744⟩, ⟨(-180435887584505 : ℚ) / 576460752303423488, (-316244878033033 : ℚ) / 1152921504606846976⟩, ⟨(32503503474919 : ℚ) / 576460752303423488, (62381568957707 : ℚ) / 576460752303423488⟩], ![⟨(366215634029801 : ℚ) / 288230376151711744, (1747295688223091 : ℚ) / 1152921504606846976⟩, ⟨(-1019907194302821 : ℚ) / 576460752303423488, (-1756252022648881 : ℚ) / 1152921504606846976⟩, ⟨(798583573764211 : ℚ) / 1152921504606846976, (551105490314489 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg7Trace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
