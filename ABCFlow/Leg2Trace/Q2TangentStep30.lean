/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState31
import ABCFlow.Leg2Data.Q2TangentState30
import ABCFlow.Leg2Trace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(4178993272423 : ℚ) / 576460752303423488, (1197291967721 : ℚ) / 144115188075855872⟩, ⟨(-3089014841757 : ℚ) / 1152921504606846976, (-2440604331879 : ℚ) / 1152921504606846976⟩, ⟨(3342982909489 : ℚ) / 576460752303423488, (466763020537 : ℚ) / 72057594037927936⟩], ![⟨(12759378464473 : ℚ) / 1152921504606846976, (11017184505529 : ℚ) / 576460752303423488⟩, ⟨(-762098249419653 : ℚ) / 1152921504606846976, (-372711934300997 : ℚ) / 576460752303423488⟩, ⟨(-690364845850873 : ℚ) / 1152921504606846976, (-679952175483135 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg2Trace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
