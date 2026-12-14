/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState89
import ABCFlow.Leg2Data.Q0TangentState88
import ABCFlow.Leg2Trace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-12781388282209 : ℚ) / 576460752303423488, (739570568327 : ℚ) / 576460752303423488⟩, ⟨(-588955563887337 : ℚ) / 1152921504606846976, (-258202992599653 : ℚ) / 576460752303423488⟩, ⟨(-315733000690677 : ℚ) / 576460752303423488, (-562359872298691 : ℚ) / 1152921504606846976⟩], ![⟨(-41521328765175 : ℚ) / 288230376151711744, (-67497955935973 : ℚ) / 1152921504606846976⟩, ⟨(-1161624802512689 : ℚ) / 576460752303423488, (-510617816779703 : ℚ) / 288230376151711744⟩, ⟨(-1141988932164771 : ℚ) / 576460752303423488, (-500647736644461 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg2Trace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
